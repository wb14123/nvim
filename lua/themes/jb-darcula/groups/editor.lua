-- UI, gutter, floats, diffs and diagnostics for the Darcula scheme.
-- Values come from Darcula.xml / ManyIslandsDarcula.theme.json (see init.lua).
return function(p)
  local hl = {}

  ---------------------------------------------------------------------------
  -- base surfaces
  ---------------------------------------------------------------------------
  hl.Normal = { fg = p.fg, bg = p.bg }
  hl.NormalNC = { fg = p.fg, bg = p.bg }
  -- markdown prose foreground; window mapping lives in themes/jb-darcula/init.lua
  hl.MarkdownNormal = { fg = p.markdown_fg, bg = p.bg }
  hl.NormalFloat = { fg = p.fg, bg = p.bg_float }
  hl.FloatBorder = { fg = p.border_popup, bg = p.bg_float }
  hl.FloatTitle = { fg = p.fg_bright, bg = p.bg_float, bold = true }
  hl.FloatFooter = { fg = p.comment, bg = p.bg_float }
  hl.FloatShadow = { bg = p.shadow, blend = 80 }
  hl.FloatShadowThrough = { bg = p.shadow, blend = 100 }
  hl.MsgArea = { fg = p.fg_bright, bg = p.bg }
  hl.MsgSeparator = { fg = p.border, bg = p.bg }
  hl.MessageWindow = { fg = p.fg, bg = p.bg_float }
  hl.WinSeparator = { fg = p.border, bg = p.bg }
  hl.VertSplit = { fg = p.border, bg = p.bg }
  hl.WinBar = { fg = p.fg, bg = p.bg }
  hl.WinBarNC = { fg = p.comment, bg = p.bg }
  hl.StatusLine = { fg = p.fg_bright, bg = p.bg_status }
  hl.StatusLineNC = { fg = p.comment, bg = p.bg_status }
  hl.TabLine = { fg = p.comment, bg = p.bg }
  hl.TabLineFill = { bg = p.bg }
  hl.TabLineSel = { fg = p.fg, bg = p.bg_tab }

  ---------------------------------------------------------------------------
  -- cursor, selection, search
  ---------------------------------------------------------------------------
  hl.Cursor = { fg = p.bg, bg = p.fg_bright }
  hl.lCursor = { fg = p.bg, bg = p.fg_bright }
  hl.CursorIM = { fg = p.bg, bg = p.fg_bright }
  hl.TermCursor = { fg = p.bg, bg = p.fg_bright }
  hl.TermCursorNC = { fg = p.bg, bg = p.comment }
  hl.CursorLine = { bg = p.bg_dark }
  hl.CursorColumn = { bg = p.bg_dark }
  hl.ColorColumn = { bg = p.bg_float }
  hl.CursorLineSign = { bg = p.bg_dark }
  hl.CursorLineFold = { fg = p.comment, bg = p.bg_dark }
  hl.Visual = { bg = p.visual }
  hl.VisualNOS = { bg = p.selection_inactive }
  hl.Search = { fg = p.fg, bg = p.search }
  hl.IncSearch = { fg = p.fg_max, bg = p.search_text }
  hl.CurSearch = { fg = p.fg_max, bg = p.search, bold = true }
  hl.Substitute = { fg = p.brace_fg, bg = p.warn_bg }
  hl.MatchParen = { fg = p.brace_fg, bg = p.brace_bg, bold = true }
  hl.QuickFixLine = { bg = p.bg_dark }

  ---------------------------------------------------------------------------
  -- gutter and filler
  ---------------------------------------------------------------------------
  hl.LineNr = { fg = p.fg_dim }
  hl.LineNrAbove = { fg = p.fg_dim }
  hl.LineNrBelow = { fg = p.fg_dim }
  hl.CursorLineNr = { fg = p.lnr_active }
  hl.SignColumn = { bg = p.bg }
  hl.FoldColumn = { fg = p.comment, bg = p.bg }
  hl.Folded = { fg = "#8c8c8c", bg = p.bg_alt }
  hl.NonText = { fg = p.nontext }
  hl.EndOfBuffer = { fg = p.bg }
  hl.SpecialKey = { fg = p.nontext }
  hl.Whitespace = { fg = p.nontext }
  hl.Conceal = { fg = p.comment }
  hl.qfFileName = { link = "Directory" }
  hl.qfLineNr = { link = "LineNr" }

  ---------------------------------------------------------------------------
  -- popup menu and builtin completion
  ---------------------------------------------------------------------------
  hl.Pmenu = { fg = p.fg, bg = p.bg_float }
  hl.PmenuSel = { fg = p.fg_max, bg = p.selection }
  hl.PmenuKind = { fg = p.info, bg = p.bg_float }
  hl.PmenuKindSel = { fg = p.fg_max, bg = p.selection }
  hl.PmenuExtra = { fg = p.comment, bg = p.bg_float }
  hl.PmenuExtraSel = { fg = p.fg, bg = p.selection }
  hl.PmenuMatch = { fg = p.func, bg = p.bg_float, bold = true }
  hl.PmenuMatchSel = { fg = p.fg_max, bg = p.selection, bold = true }
  hl.PmenuSbar = { bg = p.bg_status }
  hl.PmenuThumb = { bg = p.scroll_thumb }
  hl.PmenuBorder = { fg = p.border_popup, bg = p.bg_float }
  hl.PmenuShadow = { bg = p.shadow, blend = 80 }
  hl.PmenuShadowThrough = { bg = p.shadow, blend = 100 }
  hl.WildMenu = { fg = p.fg_max, bg = p.selection }
  hl.ComplHint = { link = "NonText" }
  hl.ComplHintMore = { link = "MoreMsg" }
  hl.ComplMatchIns = { fg = p.func }
  hl.SnippetTabstop = { bg = p.visual }
  hl.SnippetTabstopActive = { bg = p.selection }

  ---------------------------------------------------------------------------
  -- messages, marks and misc UI
  ---------------------------------------------------------------------------
  hl.ErrorMsg = { fg = "#ff6b68" } -- CONSOLE_ERROR_OUTPUT
  hl.WarningMsg = { fg = p.warn }
  hl.ModeMsg = { fg = p.fg_bright, bold = true }
  hl.MoreMsg = { fg = p.ok }
  hl.OkMsg = { fg = p.ok }
  hl.Question = { fg = p.ok }
  hl.Title = { fg = p.fg, bold = true }
  hl.Directory = { fg = p.fg }
  hl.Error = { fg = p.error }
  hl.Todo = { fg = p.todo, italic = true }
  hl.Debug = { fg = p.number }
  hl.Ignore = { fg = p.comment }
  hl.Bold = { bold = true }
  hl.Italic = { italic = true }
  hl.Underlined = { underline = true }
  hl.healthError = { fg = p.error }
  hl.healthWarning = { fg = p.warn }
  hl.healthSuccess = { fg = p.ok }
  hl.debugPC = { bg = p.bg_dark }
  hl.debugBreakpoint = { fg = p.error, bg = "#3d2f2f" }

  ---------------------------------------------------------------------------
  -- spelling
  ---------------------------------------------------------------------------
  hl.SpellBad = { undercurl = true, sp = p.error }
  hl.SpellCap = { undercurl = true, sp = p.warn }
  hl.SpellLocal = { undercurl = true, sp = p.number }
  hl.SpellRare = { undercurl = true, sp = p.constant }

  ---------------------------------------------------------------------------
  -- diff / vcs
  ---------------------------------------------------------------------------
  -- Diff backgrounds carry no foreground color on purpose: Neovim draws these
  -- groups over the whole line and their fg would replace the syntax colors.
  -- See "deliberate deviations" in themes/jb-darcula/init.lua.
  hl.DiffAdd = { bg = p.diff_add }
  hl.DiffChange = { bg = p.diff_change }
  hl.DiffDelete = { bg = p.diff_delete }
  hl.DiffText = { bg = p.diff_text, bold = true }
  hl.Added = { fg = p.added }
  hl.Changed = { fg = p.modified }
  hl.Removed = { fg = p.deleted }
  hl.diffAdded = { fg = p.added }
  hl.diffRemoved = { fg = p.deleted }
  hl.diffChanged = { fg = p.modified }
  hl.diffLine = { fg = p.comment }
  hl.diffFile = { fg = p.number }
  hl.diffNewFile = { fg = p.number }
  hl.diffOldFile = { fg = p.number }

  ---------------------------------------------------------------------------
  -- diagnostics
  ---------------------------------------------------------------------------
  local diagnostics = {
    Error = { fg = p.error, bg = "#3a2f2f" },
    Warn = { fg = p.warn, bg = p.warn_bg },
    Info = { fg = p.info, bg = "#2f3d44" },
    Hint = { fg = p.hint, bg = "#2d382f" },
    Ok = { fg = p.ok, bg = "#2d382f" },
  }
  for name, c in pairs(diagnostics) do
    hl["Diagnostic" .. name] = { fg = c.fg }
    hl["DiagnosticSign" .. name] = { fg = c.fg }
    hl["DiagnosticVirtualText" .. name] = { fg = c.fg, bg = c.bg }
    hl["DiagnosticVirtualLines" .. name] = { fg = c.fg, bg = c.bg }
    hl["DiagnosticUnderline" .. name] = { undercurl = true, sp = c.fg }
    hl["DiagnosticFloating" .. name] = { fg = c.fg, bg = p.bg_float }
  end
  hl.DiagnosticDeprecated = { fg = p.comment, strikethrough = true }
  hl.DiagnosticUnnecessary = { fg = p.comment }

  ---------------------------------------------------------------------------
  -- LSP decorations
  ---------------------------------------------------------------------------
  hl.LspReferenceText = { bg = p.identifier_bg }
  hl.LspReferenceRead = { bg = p.identifier_bg }
  hl.LspReferenceWrite = { bg = p.identifier_bg }
  hl.LspReferenceTarget = { underline = true }
  hl.LspSignatureActiveParameter = { fg = p.func, bold = true }
  hl.LspCodeLens = { fg = p.lsp_dim, italic = true }
  hl.LspCodeLensSeparator = { fg = p.border }
  hl.LspInlayHint = { fg = p.lsp_dim, italic = true }
  hl.LspInfoBorder = { link = "FloatBorder" }

  return hl
end
