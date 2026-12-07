return {
  -- statusline palette that matches jb-darcula
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options = opts.options or {}
      opts.options.theme = require("themes.jb-darcula.lualine")
      return opts
    end,
  },
}
