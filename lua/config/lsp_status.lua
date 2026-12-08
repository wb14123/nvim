-- Statusline indicator for LSP startup.
--
-- Shows the attached clients and their work done progress, marks a server that
-- was spawned but is not initialized yet as "starting", and reports the two
-- silent failure modes: an executable that cannot be found, and an enabled
-- server that has no project root to start in.
--
-- Neovim logs the first case only to the LSP log, so it must be derived from the
-- config itself. The configured `cmd` is checked with vim.fn.executable().
local M = {}

local notified = {} ---@type table<string, true>
local executable = {} ---@type table<string, boolean>

--- Work done progress per client and token. Kept here because vim.lsp.status()
--- consumes the client progress ring buffer, so calling it from a statusline
--- component would draw the progress only once.
---@type table<integer, table<string, string>>
local progress = {}

--- Last computed state per buffer, dropped by every autocmd below. A statusline
--- draw asks for text, condition and color separately, which would otherwise
--- evaluate the whole state three times.
---@type table<integer, config.lsp_status.State>
local cache = {}

---@return config.lsp_status.State
local function none()
  return { kind = "none", text = "" }
end

---@param kind string
---@return boolean
local function is_problem(kind)
  return kind == "error" or kind == "noroot"
end

--- Only `begin` carries a title, `report` often carries just a message and a
--- percentage, so handle all three shapes without assuming any field exists.
---@param value lsp.WorkDoneProgressBegin|lsp.WorkDoneProgressReport
---@return string|nil
local function format_progress(value)
  local title, message = value.title, value.message
  local text
  if title and message and title ~= message then
    text = title .. ": " .. message
  else
    text = title or message
  end

  if value.percentage then
    if text then
      return string.format("%3d%%: %s", value.percentage, text)
    end
    return string.format("%3d%%", value.percentage)
  end

  return text
end

---@param cmd string
---@return boolean
local function executable_ok(cmd)
  local cached = executable[cmd]
  if cached ~= nil then
    return cached
  end
  local ok = vim.fn.executable(cmd) == 1
  executable[cmd] = ok
  return ok
end

--- Progress of one client, joined over all of its active tokens.
---@param client_id integer
---@return string
local function client_progress(client_id)
  local by_token = progress[client_id]
  if not by_token then
    return ""
  end
  local texts = {}
  for _, text in pairs(by_token) do
    texts[#texts + 1] = text
  end
  if #texts == 0 then
    return ""
  end
  table.sort(texts)
  return " " .. table.concat(texts, " ")
end

--- Enabled configs that declare support for this buffer's filetype.
--- Enabled includes configs that Neovim will refuse to start, such as one whose
--- cmd is not executable, which is what makes the failure visible.
---@param bufnr integer
---@return table<string, vim.lsp.Config>
local function applicable_configs(bufnr)
  local out = {} ---@type table<string, vim.lsp.Config>
  local ft = vim.bo[bufnr].filetype
  local buftype = vim.bo[bufnr].buftype
  -- Mirrors the buffers Neovim starts servers in itself (lsp.lua lsp_enable_callback)
  if ft == "" or (buftype ~= "" and buftype ~= "help") then
    return out
  end

  local ok, configs = pcall(vim.lsp.get_configs, { enabled = true, filetype = ft })
  if not ok then
    return out
  end

  for _, conf in ipairs(configs) do
    if conf.name then
      out[conf.name] = conf
    end
  end

  return out
end

--- Why this config cannot start, or nil when it looks usable.
---@param conf vim.lsp.Config
---@return string|nil
local function startup_problem(conf)
  local cmd = conf.cmd
  if type(cmd) == "table" and type(cmd[1]) == "string" and not executable_ok(cmd[1]) then
    return string.format("%s: '%s' not found", conf.name, cmd[1])
  end
end

--- True when a workspace_required config cannot find a root for this buffer.
---@param bufnr integer
---@param conf vim.lsp.Config
---@return boolean
local function missing_root(bufnr, conf)
  if not conf.workspace_required then
    return false
  end
  -- A root_dir wins over root_markers; assume it resolves.
  if conf.root_dir ~= nil then
    return false
  end
  local markers = conf.root_markers
  if type(markers) ~= "table" or #markers == 0 then
    return true
  end
  return vim.fs.root(bufnr, markers) == nil
end

---@param clients string[]
---@return string
local function starting(clients)
  return "LSP starting: " .. table.concat(clients, ", ")
end

---@class config.lsp_status.State
---@field kind "none"|"attached"|"starting"|"error"|"noroot"
---@field text string

---@param bufnr? integer
---@return config.lsp_status.State
function M.state(bufnr)
  bufnr = bufnr or 0
  if bufnr == 0 then
    bufnr = vim.api.nvim_get_current_buf()
  end
  -- Buffers can be wiped between an event and the deferred check.
  if not vim.api.nvim_buf_is_valid(bufnr) then
    return none()
  end

  local cached = cache[bufnr]
  if cached then
    return cached
  end

  local configs = applicable_configs(bufnr)
  local names = vim.tbl_keys(configs)
  if #names == 0 then
    return none()
  end
  table.sort(names)

  local attached, spawned = {}, {} ---@type string[], string[]
  -- `_uninitialized` is what lets a spawned-but-not-yet-initialized client be
  -- seen; the default filter only returns initialized clients.
  for _, client in ipairs(vim.lsp.get_clients({ bufnr = bufnr, _uninitialized = true })) do
    if client.initialized then
      attached[#attached + 1] = client.name .. client_progress(client.id)
    else
      spawned[#spawned + 1] = client.name
    end
  end

  local problems = {} ---@type string[]
  for _, name in ipairs(names) do
    local problem = startup_problem(configs[name])
    if problem then
      problems[#problems + 1] = problem
    end
  end

  local state ---@type config.lsp_status.State
  if #attached > 0 then
    -- A working client is more informative than a broken sibling config, so its
    -- state wins and the problems are appended.
    state = { kind = #problems > 0 and "error" or "attached", text = table.concat(attached, ", ") }
    if #problems > 0 then
      state.text = state.text .. " ! " .. table.concat(problems, ", ")
    end
  elseif #problems > 0 then
    state = { kind = "error", text = table.concat(problems, ", ") }
  elseif #spawned > 0 then
    state = { kind = "starting", text = starting(spawned) }
  else
    for _, name in ipairs(names) do
      if missing_root(bufnr, configs[name]) then
        state = { kind = "noroot", text = name .. ": no project root" }
        break
      end
    end
    state = state or { kind = "starting", text = starting(names) }
  end

  cache[bufnr] = state
  return state
end

--- Statusline text, empty when no LSP config applies to the buffer.
--- Percent signs must be escaped, they start a statusline item.
---@return string
function M.text()
  return (M.state(0).text:gsub("%%", "%%%%"))
end

--- Statusline color for the current state.
---@return { fg: string }
function M.color()
  local kind = M.state(0).kind
  if is_problem(kind) then
    return { fg = Snacks.util.color("DiagnosticError") }
  elseif kind == "starting" then
    return { fg = Snacks.util.color("DiagnosticWarn") }
  end
  return { fg = Snacks.util.color("DiagnosticOk") }
end

--- Warn once per message when startup cannot work.
---@param bufnr integer
function M.check(bufnr)
  if not vim.api.nvim_buf_is_valid(bufnr) then
    return
  end
  local st = M.state(bufnr)
  if not is_problem(st.kind) or notified[st.text] then
    return
  end
  notified[st.text] = true
  vim.notify("LSP " .. st.text, vim.log.levels.WARN)
end

--- Registers the autocmds that feed and invalidate the state, then checks the
--- current buffer. Safe to call once; the augroup is cleared on each call.
function M.setup()
  local group = vim.api.nvim_create_augroup("LspStatusIndicator", { clear = true })

  local redraw = function()
    cache = {}
    vim.cmd.redrawstatus()
  end

  vim.api.nvim_create_autocmd("LspProgress", {
    group = group,
    callback = function(ev)
      local value = ev.data.params.value
      local token = tostring(ev.data.params.token)
      local by_token = progress[ev.data.client_id] or {}
      progress[ev.data.client_id] = by_token
      if value.kind == "end" then
        by_token[token] = nil
      else
        by_token[token] = format_progress(value)
      end
      redraw()
    end,
  })

  vim.api.nvim_create_autocmd("LspDetach", {
    group = group,
    callback = function(ev)
      progress[ev.data.client_id] = nil
      redraw()
    end,
  })

  vim.api.nvim_create_autocmd("LspAttach", { group = group, callback = redraw })

  vim.api.nvim_create_autocmd({ "FileType", "BufEnter" }, {
    group = group,
    callback = function(ev)
      -- Deferred so the `nvim.lsp.enable` FileType handler and the spawn have run.
      vim.schedule(function()
        if not vim.api.nvim_buf_is_valid(ev.buf) then
          return
        end
        M.check(ev.buf)
        redraw()
      end)
    end,
  })

  M.check(vim.api.nvim_get_current_buf())
end

return M
