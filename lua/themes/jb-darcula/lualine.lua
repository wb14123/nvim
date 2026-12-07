-- lualine theme for jb-darcula.
-- The status bar uses the Islands Darcula chrome (#3c3f41) with the mode
-- segment tinted by the Darcula accents.
local p = require("themes.jb-darcula").palette

local function mode(color)
  return {
    a = { fg = p.fg_max, bg = color },
    b = { fg = p.fg, bg = p.bg_status },
    c = { fg = p.comment, bg = p.bg },
  }
end

return {
  normal = mode(p.selection),
  insert = mode(p.added),
  visual = mode(p.constant),
  replace = mode(p.error),
  command = mode(p.number),
  terminal = mode(p.keyword),
  inactive = {
    a = { fg = p.comment, bg = p.bg_status },
    b = { fg = p.comment, bg = p.bg_status },
    c = { fg = p.comment, bg = p.bg },
  },
}
