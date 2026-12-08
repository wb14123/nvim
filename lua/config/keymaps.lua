-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Disable Alt+j/k move-line keymaps to prevent accidental line swaps
-- (tmux can interpret ESC followed by j/k as Alt+j/k)
vim.keymap.del({ "n", "i", "v" }, "<A-j>")
vim.keymap.del({ "n", "i", "v" }, "<A-k>")

-- IntelliJ-style ctrl+click navigation.
-- The click position is read with getmousepos() instead of replaying
-- <LeftMouse>, so the request can be skipped before it would warn about a
-- missing server. Buffers without a capable client stay silent.
---@return boolean
local function click_position()
  local mousepos = vim.fn.getmousepos()
  if mousepos.winid == 0 or not vim.api.nvim_win_is_valid(mousepos.winid) or mousepos.line < 1 then
    return false
  end
  vim.api.nvim_set_current_win(mousepos.winid)
  -- getmousepos() columns are 1-based, nvim_win_set_cursor() wants 0-based
  vim.api.nvim_win_set_cursor(mousepos.winid, { mousepos.line, math.max(mousepos.column - 1, 0) })
  return true
end

---@param method string
---@return boolean
local function has_method(method)
  return #vim.lsp.get_clients({ bufnr = 0, method = method }) > 0
end

--- Moves to the clicked position, then runs the action if a client supports it.
---@param method string
---@param action fun()
local function lsp_click(method, action)
  if click_position() and has_method(method) then
    action()
  end
end

vim.keymap.set("n", "<C-LeftMouse>", function()
  lsp_click("textDocument/definition", function()
    vim.lsp.buf.definition({ reuse_win = true })
  end)
end, { desc = "Go to definition (ctrl+click)" })

vim.keymap.set("n", "<C-RightMouse>", function()
  lsp_click("textDocument/references", function()
    vim.lsp.buf.references(nil, { loclist = false })
  end)
end, { desc = "Find usages (ctrl+right click)" })

-- Ctrl+alt+left click, spelled the way Neovim stores it (control sorts after
-- alt), jumps back to where the definition jump started.
vim.keymap.set("n", "<M-C-LeftMouse>", "<C-o>", { desc = "Jump back" })
