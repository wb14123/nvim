-- Plugin integrations for the Darcula scheme.
-- Chrome mirrors ManyIslandsDarcula: editor/tool windows #2b2b2b,
-- popups #333333, status bar #3c3f41, selected tab #2b405a.
return function(p)
  local hl = {}

  ---------------------------------------------------------------------------
  -- bufferline.nvim -- editor tabs
  ---------------------------------------------------------------------------
  hl.BufferLineFill = { bg = p.bg }
  hl.BufferLineBackground = { fg = p.comment, bg = p.bg }
  hl.BufferLineBuffer = { fg = p.comment, bg = p.bg }
  hl.BufferLineBufferVisible = { fg = p.fg, bg = p.bg }
  hl.BufferLineBufferSelected = { fg = p.fg, bg = p.bg_tab }
  hl.BufferLineCloseButton = { fg = p.comment, bg = p.bg }
  hl.BufferLineCloseButtonVisible = { fg = p.comment, bg = p.bg }
  hl.BufferLineCloseButtonSelected = { fg = p.fg, bg = p.bg_tab }
  hl.BufferLineSeparator = { fg = p.bg, bg = p.bg }
  hl.BufferLineSeparatorVisible = { fg = p.bg, bg = p.bg }
  hl.BufferLineSeparatorSelected = { fg = p.bg, bg = p.bg_tab }
  hl.BufferLineIndicatorSelected = { fg = p.link, bg = p.bg_tab }
  hl.BufferLineIndicatorVisible = { fg = p.comment, bg = p.bg }
  hl.BufferLineModified = { fg = p.modified, bg = p.bg }
  hl.BufferLineModifiedVisible = { fg = p.modified, bg = p.bg }
  hl.BufferLineModifiedSelected = { fg = p.modified, bg = p.bg_tab }
  hl.BufferLineDuplicate = { fg = p.comment, bg = p.bg, italic = true }
  hl.BufferLineDuplicateVisible = { fg = p.comment, bg = p.bg, italic = true }
  hl.BufferLineDuplicateSelected = { fg = p.comment, bg = p.bg_tab, italic = true }
  hl.BufferLineNumbers = { fg = p.comment, bg = p.bg }
  hl.BufferLineNumbersVisible = { fg = p.comment, bg = p.bg }
  hl.BufferLineNumbersSelected = { fg = p.fg, bg = p.bg_tab }
  hl.BufferLinePick = { fg = p.error, bg = p.bg, bold = true }
  hl.BufferLinePickVisible = { fg = p.error, bg = p.bg, bold = true }
  hl.BufferLinePickSelected = { fg = p.error, bg = p.bg_tab, bold = true }
  hl.BufferLineOffsetSeparator = { fg = p.border, bg = p.bg }
  hl.BufferLineTruncMarker = { fg = p.comment, bg = p.bg }
  hl.BufferLineGroupSeparator = { fg = p.border, bg = p.bg }
  hl.BufferLineGroupLabel = { fg = p.fg, bg = p.selection }
  hl.BufferLineTab = { fg = p.comment, bg = p.bg }
  hl.BufferLineTabSelected = { fg = p.fg, bg = p.bg_tab }
  hl.BufferLineTabClose = { fg = p.comment, bg = p.bg }
  hl.BufferLineTabSeparator = { fg = p.bg, bg = p.bg }
  hl.BufferLineTabSeparatorSelected = { fg = p.bg, bg = p.bg_tab }

  local bufferline_diagnostics = {
    Diagnostic = p.info,
    Error = p.error,
    Info = p.info,
    Warning = p.warn,
    Hint = p.hint,
    ErrorDiagnostic = p.error,
    WarningDiagnostic = p.warn,
    InfoDiagnostic = p.info,
    HintDiagnostic = p.hint,
  }
  for name, color in pairs(bufferline_diagnostics) do
    hl["BufferLine" .. name] = { fg = color, bg = p.bg }
    hl["BufferLine" .. name .. "Visible"] = { fg = color, bg = p.bg }
    hl["BufferLine" .. name .. "Selected"] = { fg = color, bg = p.bg_tab }
  end

  ---------------------------------------------------------------------------
  -- blink.cmp -- completion menu
  ---------------------------------------------------------------------------
  hl.BlinkCmpMenu = { fg = p.fg, bg = p.bg_float }
  hl.BlinkCmpMenuBorder = { fg = p.border_popup, bg = p.bg_float }
  hl.BlinkCmpMenuSelection = { fg = p.fg_max, bg = p.selection }
  hl.BlinkCmpLabel = { fg = p.fg }
  hl.BlinkCmpLabelDeprecated = { fg = p.comment, strikethrough = true }
  hl.BlinkCmpLabelMatch = { fg = p.func }
  hl.BlinkCmpLabelDetail = { fg = p.comment }
  hl.BlinkCmpLabelDetails = { fg = p.comment }
  hl.BlinkCmpLabelDescription = { fg = p.comment }
  hl.BlinkCmpKind = { fg = p.info }
  hl.BlinkCmpSource = { fg = p.comment }
  hl.BlinkCmpDoc = { fg = p.fg, bg = p.bg_float }
  hl.BlinkCmpDocBorder = { fg = p.border_popup, bg = p.bg_float }
  hl.BlinkCmpDocSeparator = { fg = p.border, bg = p.bg_float }
  hl.BlinkCmpDocCursorLine = { bg = p.bg_dark }
  hl.BlinkCmpSignatureHelp = { fg = p.fg, bg = p.bg_float }
  hl.BlinkCmpSignatureHelpBorder = { fg = p.border_popup, bg = p.bg_float }
  hl.BlinkCmpSignatureHelpActiveParameter = { fg = p.func, bold = true }
  hl.BlinkCmpScrollBarGutter = { bg = p.bg_status }
  hl.BlinkCmpScrollBarThumb = { bg = p.scroll_thumb }
  hl.BlinkCmpGhostText = { fg = p.comment, italic = true }

  local blink_kinds = {
    Class = p.fg,
    Color = p.number,
    Constant = p.constant,
    Constructor = p.type_ref,
    Copilot = p.comment,
    Enum = p.fg,
    EnumMember = p.constant,
    Event = p.func,
    Field = p.field,
    File = p.fg,
    Folder = p.fg,
    Function = p.func,
    Interface = p.fg,
    Keyword = p.keyword,
    Method = p.func,
    Module = p.fg,
    Operator = p.fg,
    Property = p.field,
    Reference = p.func,
    Snippet = p.keyword,
    Struct = p.fg,
    Text = p.fg,
    TypeParameter = p.fg,
    Unit = p.number,
    Value = p.string,
    Variable = p.fg,
  }
  for kind, color in pairs(blink_kinds) do
    hl["BlinkCmpKind" .. kind] = { fg = color }
  end

  ---------------------------------------------------------------------------
  -- snacks.nvim -- picker
  ---------------------------------------------------------------------------
  hl.SnacksPickerFile = { fg = p.fg }
  hl.SnacksPickerDir = { fg = p.comment }
  hl.SnacksPickerDirectory = { fg = p.fg }
  hl.SnacksPickerMatch = { fg = p.brace_fg, bold = true }
  hl.SnacksPickerTotals = { fg = p.comment }
  hl.SnacksPickerDimmed = { fg = p.comment }
  hl.SnacksPickerPathHidden = { fg = p.comment }
  hl.SnacksPickerPathIgnored = { fg = p.comment }
  hl.SnacksPickerBufNr = { fg = p.comment }
  hl.SnacksPickerTree = { fg = p.indent }
  hl.SnacksPickerIcon = { fg = p.info }
  hl.SnacksPickerIconFile = { fg = p.info }
  hl.SnacksPickerComment = { fg = p.comment }
  hl.SnacksPickerDelim = { fg = p.border }
  hl.SnacksPickerRule = { fg = p.border }
  hl.SnacksPickerSelected = { fg = p.func }
  hl.SnacksPickerSpecial = { fg = p.keyword }

  ---------------------------------------------------------------------------
  -- snacks.nvim -- dashboard, indent, notifier, input, floating windows
  ---------------------------------------------------------------------------
  hl.SnacksDashboardNormal = { fg = p.fg, bg = p.bg }
  hl.SnacksDashboardHeader = { fg = p.keyword, bold = true }
  hl.SnacksDashboardTitle = { fg = p.fg_bright, bold = true }
  hl.SnacksDashboardIcon = { fg = p.func }
  hl.SnacksDashboardKey = { fg = p.keyword }
  hl.SnacksDashboardDesc = { fg = p.fg }
  hl.SnacksDashboardFile = { fg = p.string }
  hl.SnacksDashboardDir = { fg = p.comment }
  hl.SnacksDashboardFooter = { fg = p.comment }
  hl.SnacksDashboardSpecial = { fg = p.annotation }
  hl.SnacksDashboardTerminal = { link = "SnacksDashboardNormal" }

  hl.SnacksIndent = { fg = p.indent }
  hl.SnacksIndentBlank = { link = "SnacksIndent" }
  hl.SnacksIndentScope = { fg = p.indent_active }
  hl.SnacksIndentChunk = { link = "SnacksIndentScope" }
  hl.SnacksStatusColumnMark = { fg = p.added }

  local notifier = {
    Trace = p.nontext,
    Debug = p.nontext,
    Info = p.info,
    Warn = p.warn,
    Error = p.error,
  }
  for level, color in pairs(notifier) do
    hl["SnacksNotifier" .. level] = { fg = p.fg, bg = p.bg_float }
    hl["SnacksNotifierIcon" .. level] = { fg = color }
    hl["SnacksNotifierTitle" .. level] = { fg = color, bold = true }
    hl["SnacksNotifierBorder" .. level] = { fg = color, bg = p.bg_float }
    hl["SnacksNotifierFooter" .. level] = { fg = p.comment }
  end
  hl.SnacksNotifierMinimal = { fg = p.fg, bg = p.bg_float }
  hl.SnacksNotifierHistory = { fg = p.fg, bg = p.bg_float }
  hl.SnacksNotifierHistoryTitle = { fg = p.fg_bright, bold = true }
  hl.SnacksNotifierHistoryDateTime = { fg = p.comment }

  hl.SnacksInputNormal = { fg = p.fg, bg = p.bg_float }
  hl.SnacksInputBorder = { fg = p.border_popup, bg = p.bg_float }
  hl.SnacksInputTitle = { fg = p.fg_bright, bg = p.bg_float, bold = true }
  hl.SnacksInputPrompt = { link = "SnacksInputTitle" }
  hl.SnacksInputIcon = { fg = p.func }

  hl.SnacksNormal = { fg = p.fg, bg = p.bg_float }
  hl.SnacksNormalNC = { fg = p.fg, bg = p.bg_float }
  hl.SnacksTitle = { fg = p.fg_bright, bg = p.bg_float, bold = true }
  hl.SnacksFooter = { fg = p.comment, bg = p.bg_float }
  hl.SnacksFooterKey = { fg = p.keyword }
  hl.SnacksFooterDesc = { fg = p.comment }
  hl.SnacksWinBar = { fg = p.fg, bold = true }
  hl.SnacksWinBarNC = { link = "SnacksWinBar" }
  hl.SnacksWinSeparator = { fg = p.border }
  hl.SnacksWinKey = { fg = p.keyword }
  hl.SnacksWinKeySep = { fg = p.nontext }
  hl.SnacksWinKeyDesc = { fg = p.fg }
  hl.SnacksWinIcon = { fg = p.func }
  hl.SnacksBackdrop = { bg = p.shadow, blend = 60 }
  hl.SnacksZenIcon = { fg = p.warn }

  ---------------------------------------------------------------------------
  -- noice.nvim -- cmdline, messages, lsp progress
  ---------------------------------------------------------------------------
  hl.NoiceCmdline = { fg = p.fg, bg = p.bg_float }
  hl.NoiceCmdlinePopup = { fg = p.fg, bg = p.bg_float }
  hl.NoiceCmdlinePopupBorder = { fg = p.border_popup, bg = p.bg_float }
  hl.NoiceCmdlinePopupTitle = { fg = p.fg_bright, bg = p.bg_float, bold = true }
  hl.NoiceCmdlineIcon = { fg = p.info }
  hl.NoiceCmdlineIconSearch = { fg = p.warn }
  hl.NoiceCmdlinePrompt = { fg = p.keyword }
  hl.NoiceConfirm = { fg = p.fg, bg = p.bg_float }
  hl.NoiceConfirmBorder = { fg = p.border_popup, bg = p.bg_float }
  hl.NoiceMini = { fg = p.fg_bright, bg = p.bg_status }
  hl.NoicePopup = { fg = p.fg, bg = p.bg_float }
  hl.NoicePopupBorder = { fg = p.border_popup, bg = p.bg_float }
  hl.NoicePopupmenu = { fg = p.fg, bg = p.bg_float }
  hl.NoicePopupmenuBorder = { fg = p.border_popup, bg = p.bg_float }
  hl.NoicePopupmenuMatch = { fg = p.func, bold = true }
  hl.NoicePopupmenuSelected = { fg = p.fg_max, bg = p.selection }
  hl.NoiceScrollbar = { bg = p.bg_status }
  hl.NoiceScrollbarThumb = { bg = p.scroll_thumb }
  hl.NoiceSplit = { fg = p.fg, bg = p.bg_float }
  hl.NoiceSplitBorder = { fg = p.border_popup, bg = p.bg_float }
  hl.NoiceVirtualText = { fg = p.info }
  hl.NoiceFormatProgressDone = { fg = p.added }
  hl.NoiceFormatProgressTodo = { fg = p.comment }
  hl.NoiceFormatTitle = { fg = p.fg_bright, bold = true }
  hl.NoiceFormatEvent = { fg = p.comment }
  hl.NoiceFormatKind = { fg = p.comment }
  hl.NoiceFormatDate = { fg = p.comment }
  hl.NoiceFormatConfirm = { bg = p.bg_dark }
  hl.NoiceFormatConfirmDefault = { fg = p.fg_max, bg = p.selection, bold = true }
  hl.NoiceFormatLevelDebug = { fg = p.comment }
  hl.NoiceFormatLevelTrace = { fg = p.comment }
  hl.NoiceFormatLevelOff = { fg = p.comment }
  hl.NoiceFormatLevelInfo = { fg = p.info }
  hl.NoiceFormatLevelWarn = { fg = p.warn }
  hl.NoiceFormatLevelError = { fg = p.error }
  hl.NoiceLspProgressSpinner = { fg = p.constant }
  hl.NoiceLspProgressTitle = { fg = p.comment }
  hl.NoiceLspProgressClient = { fg = p.fg }
  hl.NoiceCompletionItemKindDefault = { fg = p.info }
  hl.NoiceHiddenCursor = { blend = 100 }

  ---------------------------------------------------------------------------
  -- trouble.nvim -- tool window
  ---------------------------------------------------------------------------
  hl.TroubleNormal = { fg = p.fg, bg = p.bg }
  hl.TroubleNormalNC = { fg = p.fg, bg = p.bg }
  hl.TroubleText = { fg = p.fg }
  hl.TroubleIndent = { fg = p.indent }
  hl.TroublePos = { fg = p.comment }
  hl.TroubleCount = { fg = p.comment }
  hl.TroubleFilename = { fg = p.fg }
  hl.TroubleDirectory = { fg = p.fg }
  hl.TroubleCode = { fg = p.constant }
  hl.TroubleSource = { fg = p.comment }
  hl.TroublePreview = { bg = p.visual }

  ---------------------------------------------------------------------------
  -- gitsigns.nvim
  ---------------------------------------------------------------------------
  hl.GitSignsAdd = { fg = p.added }
  hl.GitSignsChange = { fg = p.modified }
  hl.GitSignsDelete = { fg = p.error }
  hl.GitSignsTopdelete = { fg = p.error }
  hl.GitSignsChangedelete = { fg = p.warn }
  hl.GitSignsUntracked = { fg = p.added }
  hl.GitSignsCurrentLineBlame = { fg = p.lsp_dim, italic = true }
  for _, sign in ipairs({ "Add", "Change", "Delete", "Topdelete", "Changedelete", "Untracked" }) do
    hl["GitSigns" .. sign .. "Nr"] = { link = "GitSigns" .. sign }
  end

  ---------------------------------------------------------------------------
  -- mini.icons
  ---------------------------------------------------------------------------
  hl.MiniIconsAzure = { fg = p.info }
  hl.MiniIconsBlue = { fg = p.link }
  hl.MiniIconsCyan = { fg = p.type_ref }
  hl.MiniIconsGreen = { fg = p.added }
  hl.MiniIconsGrey = { fg = p.comment }
  hl.MiniIconsOrange = { fg = p.keyword }
  hl.MiniIconsPurple = { fg = p.constant }
  hl.MiniIconsRed = { fg = p.error }
  hl.MiniIconsYellow = { fg = p.func }

  ---------------------------------------------------------------------------
  -- which-key.nvim
  ---------------------------------------------------------------------------
  hl.WhichKey = { fg = p.func }
  hl.WhichKeyGroup = { fg = p.keyword }
  hl.WhichKeyDesc = { fg = p.fg }
  hl.WhichKeySeparator = { fg = p.comment }
  hl.WhichKeyFloat = { bg = p.bg_float }
  hl.WhichKeyBorder = { fg = p.border_popup, bg = p.bg_float }
  hl.WhichKeyNormal = { fg = p.fg, bg = p.bg_float }
  hl.WhichKeyTitle = { fg = p.fg_bright, bg = p.bg_float, bold = true }
  hl.WhichKeyValue = { fg = p.comment }
  hl.WhichKeyIcon = { fg = p.info }

  ---------------------------------------------------------------------------
  -- flash.nvim
  ---------------------------------------------------------------------------
  hl.FlashBackdrop = { fg = p.comment }
  hl.FlashLabel = { fg = p.brace_fg, bg = p.brace_bg, bold = true }
  hl.FlashMatch = { fg = p.fg, bg = p.search }
  hl.FlashCurrent = { fg = p.fg_max, bg = p.search_text, bold = true }
  hl.FlashCursor = { fg = p.bg, bg = p.fg_bright }
  hl.FlashPrompt = { fg = p.fg }
  hl.FlashPromptIcon = { fg = p.keyword }

  ---------------------------------------------------------------------------
  -- render-markdown.nvim
  ---------------------------------------------------------------------------
  -- headings use the Darcula keyword orange (see groups/syntax.lua)
  for level = 1, 6 do
    hl["RenderMarkdownH" .. level] = { fg = p.keyword, bg = p.bg_status, bold = true }
    hl["RenderMarkdownH" .. level .. "Bg"] = { bg = p.bg_status }
  end
  hl.RenderMarkdownBullet = { fg = p.keyword }
  hl.RenderMarkdownChecked = { fg = p.ok }
  hl.RenderMarkdownUnchecked = { fg = p.comment }
  hl.RenderMarkdownTodo = { fg = p.todo, italic = true }
  -- ManyIslandsDarcula "Code.Block": border only (BorderDark), no fill
  hl.RenderMarkdownCode = {}
  hl.RenderMarkdownCodeBorder = { fg = p.border_dark }
  hl.RenderMarkdownCodeFallback = { fg = p.fg }
  hl.RenderMarkdownCodeInfo = { fg = p.comment }
  hl.RenderMarkdownCodeInline = { fg = p.string }
  hl.RenderMarkdownDash = { fg = p.border }
  hl.RenderMarkdownIndent = { fg = p.indent }
  hl.RenderMarkdownLink = { fg = p.link, underline = true }
  hl.RenderMarkdownLinkTitle = { fg = p.fg }
  hl.RenderMarkdownWikiLink = { link = "RenderMarkdownLink" }
  hl.RenderMarkdownMath = { fg = p.number }
  hl.RenderMarkdownQuote = { fg = p.comment }
  for level = 1, 6 do
    hl["RenderMarkdownQuote" .. level] = { fg = p.comment }
  end
  hl.RenderMarkdownSign = { fg = p.border }
  hl.RenderMarkdownTableHead = { fg = p.fg, bold = true }
  hl.RenderMarkdownTableRow = { fg = p.fg }
  hl.RenderMarkdownHtmlComment = { fg = p.comment }
  hl.RenderMarkdownInlineHighlight = { link = "RenderMarkdownCodeInline" }
  hl.RenderMarkdownError = { fg = p.error }
  hl.RenderMarkdownWarn = { fg = p.warn }
  hl.RenderMarkdownInfo = { fg = p.info }
  hl.RenderMarkdownHint = { fg = p.hint }
  hl.RenderMarkdownSuccess = { fg = p.ok }

  ---------------------------------------------------------------------------
  -- diffview.nvim
  ---------------------------------------------------------------------------
  hl.DiffviewNormal = { fg = p.fg, bg = p.bg }
  hl.DiffviewPrimary = { fg = p.fg, bg = p.bg }
  hl.DiffviewSecondary = { fg = p.fg, bg = p.bg }
  hl.DiffviewCursorLine = { bg = p.bg_dark }
  hl.DiffviewDim1 = { fg = p.comment }
  hl.DiffviewWinSeparator = { fg = p.border }
  hl.DiffviewFilePanelTitle = { fg = p.fg, bold = true }
  hl.DiffviewFilePanelFileName = { fg = p.fg }
  hl.DiffviewFilePanelCounter = { fg = p.comment }
  hl.DiffviewFilePanelSelected = { fg = p.fg_max, bg = p.selection }
  hl.DiffviewFilePanelPath = { fg = p.comment }
  -- old-side buffer of a 2-way diff: DiffAdd rendered as a deletion.
  -- Background only, so the syntax colors of the code stay visible.
  -- diffview.nvim rebuilds this group from DiffDelete at startup.
  hl.DiffviewDiffAddAsDelete = { bg = p.diff_delete }

  ---------------------------------------------------------------------------
  -- nvim-dap-ui
  ---------------------------------------------------------------------------
  hl.DapUINormal = { fg = p.fg, bg = p.bg_float }
  hl.DapUINormalNC = { fg = p.fg, bg = p.bg_float }
  hl.DapUIFloatNormal = { fg = p.fg, bg = p.bg_float }
  hl.DapUIFloatBorder = { fg = p.border_popup, bg = p.bg_float }
  hl.DapUIEndofBuffer = { fg = p.bg_float }
  hl.DapUIDecoration = { fg = p.border }
  hl.DapUILineNumber = { fg = p.comment }
  hl.DapUIScope = { fg = p.keyword }
  hl.DapUIVariable = { fg = p.fg }
  hl.DapUIValue = { fg = p.number }
  hl.DapUIType = { fg = p.type_ref }
  hl.DapUIThread = { fg = p.fg }
  hl.DapUIStoppedThread = { fg = p.func, bold = true }
  hl.DapUICurrentFrameName = { fg = p.func, bold = true }
  hl.DapUIFrameName = { fg = p.fg }
  hl.DapUIWatchesValue = { fg = p.number }
  hl.DapUIWatchesEmpty = { fg = p.comment }
  hl.DapUIWatchesError = { fg = p.error }
  hl.DapUIModifiedValue = { fg = p.func, bold = true }
  hl.DapUISource = { fg = p.constant }
  hl.DapUIBreakpointsCurrentLine = { fg = p.func, bold = true }
  hl.DapUIBreakpointsLine = { fg = p.error }
  hl.DapUIBreakpointsDisabledLine = { fg = p.comment }
  hl.DapUIBreakpointsInfo = { fg = p.info }
  hl.DapUIBreakpointsPath = { fg = p.fg }
  hl.DapUIWinSelect = { fg = p.keyword, bold = true }
  hl.DapUIPlayPause = { fg = p.added }
  hl.DapUIRestart = { fg = p.added }
  hl.DapUIStop = { fg = p.error }
  hl.DapUIStepBack = { fg = p.fg }
  hl.DapUIStepInto = { fg = p.fg }
  hl.DapUIStepOut = { fg = p.fg }
  hl.DapUIStepOver = { fg = p.fg }
  hl.DapUIUnavailable = { fg = p.comment }
  for _, name in ipairs({
    "DapUIPlayPauseNC",
    "DapUIRestartNC",
    "DapUIStopNC",
    "DapUIStepBackNC",
    "DapUIStepIntoNC",
    "DapUIStepOutNC",
    "DapUIStepOverNC",
    "DapUIUnavailableNC",
  }) do
    hl[name] = { link = name:gsub("NC$", "") }
  end

  ---------------------------------------------------------------------------
  -- lazy.nvim UI
  ---------------------------------------------------------------------------
  hl.LazyNormal = { fg = p.fg, bg = p.bg_float }
  hl.LazyButton = { fg = p.fg, bg = p.bg_alt }
  hl.LazyButtonActive = { fg = p.fg_max, bg = p.selection }
  hl.LazyH1 = { fg = p.fg_max, bg = p.selection, bold = true }
  hl.LazyH2 = { fg = p.fg, bold = true }
  hl.LazyProp = { fg = p.comment }
  hl.LazyDimmed = { fg = p.comment }
  hl.LazyComment = { fg = p.comment }
  hl.LazyValue = { fg = p.string }
  hl.LazyCommit = { fg = p.func }
  hl.LazyCommitType = { fg = p.fg, bold = true }
  hl.LazyCommitScope = { fg = p.fg, italic = true }
  hl.LazyCommitIssue = { fg = p.number }
  hl.LazySpecial = { fg = p.keyword }
  hl.LazyDir = { fg = p.fg }
  hl.LazyUrl = { fg = p.link, underline = true }
  hl.LazyLocal = { fg = p.constant }
  hl.LazyNoCond = { fg = p.warn }
  hl.LazyProgressDone = { fg = p.added }
  hl.LazyProgressTodo = { fg = p.comment }
  hl.LazyError = { fg = p.error }
  hl.LazyWarning = { fg = p.warn }
  hl.LazyInfo = { fg = p.info }
  hl.LazyTaskOutput = { fg = p.fg }
  hl.LazyBackdrop = { bg = p.shadow, blend = 60 }

  ---------------------------------------------------------------------------
  -- mason.nvim UI
  ---------------------------------------------------------------------------
  hl.MasonNormal = { fg = p.fg, bg = p.bg_float }
  hl.MasonBackdrop = { bg = p.shadow, blend = 60 }
  hl.MasonHeading = { fg = p.fg, bold = true }
  hl.MasonHeader = { fg = p.bg, bg = p.keyword, bold = true }
  hl.MasonHeaderSecondary = { fg = p.bg, bg = p.number, bold = true }
  hl.MasonHighlight = { fg = p.number }
  hl.MasonHighlightBlock = { fg = p.bg, bg = p.number }
  hl.MasonHighlightBlockBold = { fg = p.bg, bg = p.number, bold = true }
  hl.MasonHighlightSecondary = { fg = p.keyword }
  hl.MasonHighlightBlockSecondary = { fg = p.bg, bg = p.keyword }
  hl.MasonHighlightBlockBoldSecondary = { fg = p.bg, bg = p.keyword, bold = true }
  hl.MasonLink = { fg = p.link, underline = true }
  hl.MasonMuted = { fg = p.comment }
  hl.MasonMutedBlock = { fg = p.comment, bg = p.bg_alt }
  hl.MasonMutedBlockBold = { fg = p.comment, bg = p.bg_alt, bold = true }
  hl.MasonError = { fg = p.error }
  hl.MasonWarning = { fg = p.warn }

  ---------------------------------------------------------------------------
  -- todo-comments.nvim
  ---------------------------------------------------------------------------
  hl.TodoBgTODO = { fg = p.bg, bg = p.todo, bold = true }
  hl.TodoFgTODO = { fg = p.todo, italic = true }
  hl.TodoSignTODO = { fg = p.todo }

  local todo = {
    FIX = p.error,
    HACK = p.keyword,
    WARN = p.warn,
    PERF = p.number,
    NOTE = p.added,
    TEST = p.constant,
  }
  for name, color in pairs(todo) do
    hl["TodoBg" .. name] = { fg = p.bg, bg = color, bold = true }
    hl["TodoFg" .. name] = { fg = color, bold = true }
    hl["TodoSign" .. name] = { fg = color }
  end

  ---------------------------------------------------------------------------
  -- grug-far.nvim
  ---------------------------------------------------------------------------
  hl.GrugFarResultsMatch = { fg = p.brace_fg, bg = p.brace_bg, bold = true }
  hl.GrugFarResultsMatchAdded = { fg = p.added, bg = p.diff_add }
  hl.GrugFarResultsMatchRemoved = { fg = p.error, bg = p.diff_delete }
  hl.GrugFarResultsPath = { fg = p.link, underline = true }
  hl.GrugFarResultsLineNr = { fg = p.comment }
  hl.GrugFarResultsColumnNr = { fg = p.comment }
  hl.GrugFarResultsCursorLineNo = { fg = p.lnr_active }
  hl.GrugFarResultsHeader = { fg = p.comment }
  hl.GrugFarResultsStats = { fg = p.comment }
  hl.GrugFarResultsNumberLabel = { fg = p.constant }
  hl.GrugFarResultsAddIndicator = { fg = p.added }
  hl.GrugFarResultsChangeIndicator = { fg = p.modified }
  hl.GrugFarResultsRemoveIndicator = { fg = p.error }
  hl.GrugFarResultsDiffSeparatorIndicator = { fg = p.border }
  hl.GrugFarInputLabel = { fg = p.keyword }
  hl.GrugFarInputPlaceholder = { fg = p.comment }
  hl.GrugFarHelpHeader = { fg = p.fg, bold = true }
  hl.GrugFarHelpHeaderKey = { fg = p.keyword }
  hl.GrugFarHelpWinHeader = { fg = p.fg, bold = true }

  return hl
end
