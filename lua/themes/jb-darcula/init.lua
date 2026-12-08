-- ==========================================================================
--  jb-darcula -- hand written colorscheme that mirrors the JetBrains Darcula
--  editor scheme as it renders in IntelliJ IDEA with the "Islands Darcula"
--  look and feel.
--
--  Values are copied verbatim from the local IDE installation:
--    /usr/share/idea/lib/intellij.platform.ide.impl.jar
--      DefaultColorSchemesManager.xml  -> scheme name="Darcula"
--      themes/islands/ManyIslandsDarcula.theme.json
--    ~/.config/JetBrains/IntelliJIdea2026.2/colors/_@user_Darcula.icls
--      (font only: Source Code Pro 16, line spacing 1.2)
--
--  Deliberate deviations from the IDE:
--    markdown prose      #c5c9c5  user's previous kanagawa foreground
--    markdown headings   #cc7832  IDE falls back to CONSTANT purple
--    diff backgrounds    lighter tints (see below) and no foreground color.
--                        Neovim paints DiffAdd/DiffChange/DiffDelete/DiffText
--                        over the whole line, so an fg value erases the syntax
--                        colors of the code. Deleted lines get a faint warm
--                        tint instead of the red text that the IDE uses.
--
--  Key Darcula values:
--    editor background          #2b2b2b        TEXT / BackgroundDark
--    editor foreground          #a9b7c6        TEXT
--    caret row                  #323232        CARET_ROW_COLOR
--    caret                      #bbbbbb        CARET_COLOR
--    selection                  #214283        SELECTION_BACKGROUND
--    list selection             #304c80        SelectionActive
--    gutter line numbers        #606366        LINE_NUMBERS_COLOR
--    current line number        #a4a3a3        LINE_NUMBER_ON_CARET_ROW_COLOR
--    indent guide               #373737        INDENT_GUIDE (active #505050)
--    whitespace dots            #606060        WHITESPACES
--    comments                   #808080        DEFAULT_LINE_COMMENT
--    keywords                   #cc7832        DEFAULT_KEYWORD
--    strings                    #6a8759        DEFAULT_STRING
--    numbers                    #6897bb        DEFAULT_NUMBER
--    constants / fields         #9876aa        DEFAULT_CONSTANT (italic)
--    functions                  #ffc66d        DEFAULT_FUNCTION_DECLARATION
--    annotations                #bbb529        DEFAULT_METADATA
--    popup                      #333333        PopupBackground (border #474747)
--    status bar / toolbar       #3c3f41        BackgroundLight
--    selected tab               #2b405a        EditorTabs.underlinedTabBackground
--    errors                     #bc3f3c        ERRORS_ATTRIBUTES
--    warnings                   #bbb529        WARNING_ATTRIBUTES (background #52503a)
--    search result              #155221        SEARCH_RESULT_ATTRIBUTES
--    matched brace              #ffef28 on #3b514d
--    diff inserted/modified/deleted backgrounds
--                               31463a / 3d5c7a / 4a4242 (IDE: 294436 / 385570
--                               / 484a4a, lightened for readability)
--
--  Files:
--    lua/themes/jb-darcula/groups/editor.lua   UI, gutter, floats, diagnostics
--    lua/themes/jb-darcula/groups/syntax.lua   vim legacy, treesitter, LSP
--    lua/themes/jb-darcula/groups/plugins.lua  snacks, noice, blink, ...
--    lua/themes/jb-darcula/lualine.lua         statusline theme
--    colors/jb-darcula.lua                     :colorscheme entry point
-- ==========================================================================

local M = {}

M.palette = {
  -- surfaces
  bg = "#2b2b2b", -- editor background
  bg_dark = "#323232", -- caret row, current line
  bg_float = "#333333", -- popups, completion, floats
  bg_alt = "#3a3a3a", -- folded lines, code blocks
  bg_status = "#3c3f41", -- status bar, toolbar
  bg_tab = "#2b405a", -- selected editor tab

  -- text
  fg = "#a9b7c6", -- editor text
  fg_dim = "#606366", -- line numbers
  fg_bright = "#bbbbbb", -- console output, caret
  fg_max = "#ffffff", -- text drawn on a selection background
  -- deliberate deviation: kanagawa-dragon foreground, markdown buffers only
  markdown_fg = "#c5c9c5",
  comment = "#808080",
  doc = "#629755", -- doc comments (italic)
  nontext = "#606060", -- whitespace dots
  lnr_active = "#a4a3a3", -- LINE_NUMBER_ON_CARET_ROW_COLOR
  lsp_dim = "#666d75", -- code lens, inlay hints, blame

  -- chrome
  border = "#4d4d4d", -- right margin, method separators
  border_popup = "#474747", -- popup border
  border_dark = "#404040", -- BorderDark: separators, code block border
  visual = "#214283", -- editor selection
  selection = "#304c80", -- list / menu selection
  selection_inactive = "#474a4d",
  scroll_thumb = "#5c5c5c",
  indent = "#373737",
  indent_active = "#505050",
  identifier_bg = "#344134", -- IDENTIFIER_UNDER_CARET_ATTRIBUTES

  -- syntax accents
  keyword = "#cc7832",
  string = "#6a8759",
  number = "#6897bb",
  constant = "#9876aa",
  func = "#ffc66d",
  type_ref = "#769aa5",
  annotation = "#bbb529",
  field = "#9876aa",
  tag = "#e8bf6a",
  tag_attr = "#bababa",

  -- signals
  error = "#bc3f3c",
  warn = "#bbb529",
  warn_bg = "#52503a",
  info = "#769aa5",
  hint = "#629755",
  ok = "#629755",
  added = "#629755",
  modified = "#6897bb",
  deleted = "#6c6c6c",
  search = "#155221",
  search_text = "#32593d",
  brace_fg = "#ffef28",
  brace_bg = "#3b514d",
  diff_add = "#31463a",
  diff_change = "#3d5c7a",
  diff_text = "#48709a",
  diff_delete = "#4a4242",
  todo = "#a8c023",
  link = "#287bde",
  shadow = "#232323",
}

--- Terminal palette derived from the Darcula accents (JetBrains does not
--- ship an explicit ANSI list with the scheme, so these are matched by eye).
M.terminal = {
  "#2b2b2b",
  "#bc3f3c",
  "#629755",
  "#bbb529",
  "#6897bb",
  "#9876aa",
  "#769aa5",
  "#a9b7c6",
  "#666666",
  "#ff6b68",
  "#7fa46f",
  "#d5c06a",
  "#7ea6d1",
  "#b48cc7",
  "#8fb2b8",
  "#ffffff",
}

local function set(groups)
  for name, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, name, spec)
  end
end

-- Markdown prose uses palette.markdown_fg instead of Darcula's #a9b7c6.
-- Highlights are global, so markdown windows get a window-local mapping.
local markdown_group = "jb_darcula_markdown_prose"
local markdown_maps = { "Normal:MarkdownNormal", "NormalNC:MarkdownNormal" }

-- returns 'winhighlight' with the markdown entries removed, or added at the end
---@param wh string|nil
---@param enable boolean
local function with_markdown_maps(wh, enable)
  local parts = {}
  for part in vim.gsplit(wh or "", ",") do
    if part ~= "" and part ~= markdown_maps[1] and part ~= markdown_maps[2] then
      parts[#parts + 1] = part
    end
  end
  if enable then
    vim.list_extend(parts, markdown_maps)
  end
  return table.concat(parts, ",")
end

local function sync_markdown_prose()
  local ft = vim.bo.filetype
  local is_markdown = ft == "markdown" or ft == "tcode"
  vim.wo.winhighlight = with_markdown_maps(vim.wo.winhighlight, is_markdown)
end

local function setup_markdown_prose()
  local group = vim.api.nvim_create_augroup(markdown_group, { clear = true })
  vim.api.nvim_create_autocmd({ "FileType", "BufWinEnter", "BufEnter" }, {
    group = group,
    callback = sync_markdown_prose,
  })
  -- let another colorscheme win: drop the mapping and this group
  vim.api.nvim_create_autocmd("ColorScheme", {
    group = group,
    callback = function()
      if vim.g.colors_name == "jb-darcula" then
        return
      end
      for _, win in ipairs(vim.api.nvim_list_wins()) do
        vim.wo[win].winhighlight = with_markdown_maps(vim.wo[win].winhighlight, false)
      end
      vim.schedule(function()
        pcall(vim.api.nvim_del_augroup_by_name, markdown_group)
      end)
    end,
  })
  sync_markdown_prose()
end

function M.load()
  vim.o.background = "dark"
  vim.o.termguicolors = true

  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  for _, mod in ipairs({ "editor", "syntax", "plugins" }) do
    set(require("themes.jb-darcula.groups." .. mod)(M.palette))
  end

  for i, color in ipairs(M.terminal) do
    vim.g["terminal_color_" .. (i - 1)] = color
  end

  setup_markdown_prose()

  vim.g.colors_name = "jb-darcula"
end

return M
