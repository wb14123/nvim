-- Syntax for the Darcula scheme.
-- Matches Darcula.xml: keywords orange, strings green, numbers blue,
-- constants purple italic, functions yellow, annotations olive, comments grey.
return function(p)
  local hl = {}

  ---------------------------------------------------------------------------
  -- vim legacy syntax
  ---------------------------------------------------------------------------
  hl.Comment = { fg = p.comment }
  hl.Constant = { fg = p.constant, italic = true }
  hl.String = { fg = p.string }
  hl.Character = { fg = p.string }
  hl.Number = { fg = p.number }
  hl.Boolean = { fg = p.keyword }
  hl.Float = { fg = p.number }
  hl.Identifier = { fg = p.fg }
  hl.Function = { fg = p.func }
  hl.Operator = { fg = p.fg }
  hl.Keyword = { fg = p.keyword }
  hl.Statement = { fg = p.keyword }
  hl.Conditional = { fg = p.keyword }
  hl.Repeat = { fg = p.keyword }
  hl.Label = { fg = p.fg }
  hl.Exception = { fg = p.keyword }
  hl.PreProc = { fg = p.keyword }
  hl.Include = { fg = p.keyword }
  hl.Define = { fg = p.keyword }
  hl.Macro = { fg = p.keyword }
  hl.PreCondit = { fg = p.keyword }
  hl.StorageClass = { fg = p.keyword }
  hl.Structure = { fg = p.keyword }
  hl.Typedef = { fg = p.keyword }
  hl.Type = { fg = p.fg }
  hl.Special = { fg = p.tag }
  hl.SpecialChar = { fg = p.tag }
  hl.Tag = { fg = p.tag }
  hl.Delimiter = { fg = p.fg }
  hl.SpecialComment = { fg = p.doc, italic = true }

  ---------------------------------------------------------------------------
  -- treesitter: keywords
  ---------------------------------------------------------------------------
  for _, name in ipairs({
    "keyword",
    "keyword.conditional",
    "keyword.conditional.ternary",
    "keyword.coroutine",
    "keyword.debug",
    "keyword.directive",
    "keyword.directive.define",
    "keyword.exception",
    "keyword.function",
    "keyword.import",
    "keyword.modifier",
    "keyword.operator",
    "keyword.repeat",
    "keyword.return",
    "keyword.type",
  }) do
    hl["@" .. name] = { fg = p.keyword }
  end

  ---------------------------------------------------------------------------
  -- treesitter: identifiers
  ---------------------------------------------------------------------------
  hl["@variable"] = { fg = p.fg }
  hl["@variable.builtin"] = { fg = p.keyword } -- this / self / super
  hl["@variable.parameter"] = { fg = p.fg }
  hl["@variable.parameter.builtin"] = { fg = p.fg }
  hl["@variable.member"] = { fg = p.field }
  hl["@property"] = { fg = p.field }
  hl["@label"] = { fg = p.fg }
  hl["@module"] = { fg = p.fg }
  hl["@module.builtin"] = { fg = p.fg }
  hl["@constructor"] = { fg = p.type_ref }
  hl["@operator"] = { fg = p.fg }

  ---------------------------------------------------------------------------
  -- treesitter: literals
  ---------------------------------------------------------------------------
  hl["@boolean"] = { fg = p.keyword }
  hl["@number"] = { fg = p.number }
  hl["@number.float"] = { fg = p.number }
  hl["@character"] = { fg = p.string }
  hl["@character.special"] = { fg = p.keyword }
  for _, name in ipairs({ "string", "string.regexp", "string.special", "string.special.path" }) do
    hl["@" .. name] = { fg = p.string }
  end
  hl["@string.special.symbol"] = { fg = p.constant }
  hl["@string.special.url"] = { fg = p.link, underline = true }
  hl["@string.documentation"] = { fg = p.doc, italic = true }
  hl["@string.escape"] = { fg = p.keyword }
  for _, name in ipairs({ "constant", "constant.builtin", "constant.macro" }) do
    hl["@" .. name] = { fg = p.constant, italic = true }
  end

  ---------------------------------------------------------------------------
  -- treesitter: types and functions
  ---------------------------------------------------------------------------
  for _, name in ipairs({ "type", "type.builtin", "type.definition" }) do
    hl["@" .. name] = { fg = p.fg }
  end
  for _, name in ipairs({ "function", "function.call", "function.method", "function.method.call" }) do
    hl["@" .. name] = { fg = p.func }
  end
  hl["@function.builtin"] = { fg = p.func }
  hl["@function.macro"] = { fg = p.func }
  hl["@attribute"] = { fg = p.annotation }
  hl["@attribute.builtin"] = { fg = p.annotation }

  ---------------------------------------------------------------------------
  -- treesitter: punctuation, comments, tags
  ---------------------------------------------------------------------------
  hl["@punctuation.delimiter"] = { fg = p.fg }
  hl["@punctuation.bracket"] = { fg = p.fg }
  hl["@punctuation.special"] = { fg = p.fg }
  hl["@comment"] = { fg = p.comment }
  hl["@comment.documentation"] = { fg = p.doc, italic = true }
  hl["@comment.error"] = { fg = p.error }
  hl["@comment.warning"] = { fg = p.warn }
  hl["@comment.note"] = { fg = p.number }
  hl["@comment.todo"] = { fg = p.todo, italic = true }
  hl["@tag"] = { fg = p.tag }
  hl["@tag.builtin"] = { fg = p.tag }
  hl["@tag.attribute"] = { fg = p.tag_attr }
  hl["@tag.delimiter"] = { fg = p.fg }

  ---------------------------------------------------------------------------
  -- treesitter: markup
  ---------------------------------------------------------------------------
  hl["@markup"] = { fg = p.fg }
  hl["@markup.strong"] = { bold = true }
  hl["@markup.italic"] = { italic = true }
  hl["@markup.strikethrough"] = { strikethrough = true }
  hl["@markup.underline"] = { underline = true }
  hl["@markup.math"] = { fg = p.number }
  hl["@markup.quote"] = { fg = p.comment, italic = true }
  hl["@markup.link"] = { fg = p.link }
  hl["@markup.link.label"] = { fg = p.fg }
  hl["@markup.link.url"] = { fg = p.link, underline = true }
  hl["@markup.raw"] = { fg = p.string }
  hl["@markup.raw.block"] = { fg = p.string }
  hl["@markup.list"] = { fg = p.keyword }
  hl["@markup.list.checked"] = { fg = p.ok }
  hl["@markup.list.unchecked"] = { fg = p.comment }

  -- headings use the Darcula keyword orange; IntelliJ's own fallback for
  -- MARKDOWN_HEADER_LEVEL_N is CONSTANT (#9876aa), replaced here by choice
  for level = 1, 6 do
    hl["@markup.heading." .. level] = { fg = p.keyword, bg = p.bg_status, bold = true }
    hl["@markup.heading." .. level .. ".delimiter"] = { fg = p.keyword, bg = p.bg_status }
  end
  hl["@markup.heading"] = { fg = p.keyword, bg = p.bg_status, bold = true }

  ---------------------------------------------------------------------------
  -- treesitter: diff
  ---------------------------------------------------------------------------
  hl["@diff.plus"] = { fg = p.added, bg = p.diff_add }
  hl["@diff.minus"] = { fg = p.error, bg = p.diff_delete }
  hl["@diff.delta"] = { fg = p.modified, bg = p.diff_change }

  ---------------------------------------------------------------------------
  -- treesitter: legacy aliases (older queries and plugins)
  ---------------------------------------------------------------------------
  local legacy = {
    ["@method"] = "@function.method",
    ["@parameter"] = "@variable.parameter",
    ["@field"] = "@variable.member",
    ["@namespace"] = "@module",
    ["@include"] = "@keyword.import",
    ["@define"] = "@keyword.directive.define",
    ["@preproc"] = "@keyword.directive",
    ["@storageclass"] = "@keyword",
    ["@conditional"] = "@keyword.conditional",
    ["@repeat"] = "@keyword.repeat",
    ["@exception"] = "@keyword.exception",
    ["@debug"] = "@keyword.debug",
    ["@annotation"] = "@attribute",
    ["@symbol"] = "@string.special.symbol",
    ["@float"] = "@number.float",
    ["@text"] = "@markup",
    ["@text.title"] = "@markup.heading",
    ["@text.literal"] = "@markup.raw",
    ["@text.uri"] = "@markup.link.url",
    ["@text.reference"] = "@markup.link.label",
    ["@text.math"] = "@markup.math",
    ["@text.emphasis"] = "@markup.italic",
    ["@text.strong"] = "@markup.strong",
    ["@text.underline"] = "@markup.underline",
    ["@text.strike"] = "@markup.strikethrough",
    ["@text.diff.add"] = "@diff.plus",
    ["@text.diff.delete"] = "@diff.minus",
    ["@text.note"] = "@comment.note",
    ["@text.warning"] = "@comment.warning",
    ["@text.danger"] = "@comment.error",
    ["@text.todo"] = "@comment.todo",
    ["@text.environment"] = "@module",
    ["@text.environment.name"] = "@module",
  }
  for from, to in pairs(legacy) do
    hl[from] = { link = to }
  end

  ---------------------------------------------------------------------------
  -- LSP semantic tokens
  ---------------------------------------------------------------------------
  local lsp = {
    class = "@type",
    enum = "@type",
    enumMember = "@constant",
    interface = "@type",
    struct = "@type",
    type = "@type",
    typeParameter = "@type",
    namespace = "@module",
    ["function"] = "@function",
    method = "@function.method",
    macro = "@function.macro",
    decorator = "@attribute",
    event = "@function",
    keyword = "@keyword",
    modifier = "@keyword",
    comment = "Comment",
    number = "@number",
    operator = "@operator",
    parameter = "@variable.parameter",
    property = "@variable.member",
    regexp = "@string.regexp",
    string = "@string",
    variable = "@variable",
  }
  for token, target in pairs(lsp) do
    hl["@lsp.type." .. token] = { link = target }
  end

  hl["@lsp.mod.deprecated"] = { strikethrough = true }
  hl["@lsp.mod.readonly"] = { italic = true }
  hl["@lsp.mod.static"] = { bold = true }
  hl["@lsp.mod.defaultLibrary"] = { italic = true }
  hl["@lsp.mod.abstract"] = { italic = true }
  hl["@lsp.typemod.variable.defaultLibrary"] = { link = "@constant.builtin" }
  hl["@lsp.typemod.variable.readonly"] = { link = "@constant" }
  hl["@lsp.typemod.variable.static"] = { link = "@constant" }
  hl["@lsp.typemod.function.defaultLibrary"] = { link = "@function.builtin" }
  hl["@lsp.typemod.method.defaultLibrary"] = { link = "@function.builtin" }
  hl["@lsp.typemod.class.defaultLibrary"] = { link = "@type.builtin" }
  hl["@lsp.typemod.property.static"] = { link = "@constant" }

  return hl
end
