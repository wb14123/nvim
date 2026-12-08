return {
  -- statusline palette that matches jb-darcula
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options = opts.options or {}
      opts.options.theme = require("themes.jb-darcula.lualine")

      -- LSP state: attached clients, progress, and startup failures.
      -- setup() is called from lua/config/autocmds.lua so the warnings do not
      -- depend on the statusline plugin being loaded.
      local lsp = require("config.lsp_status")

      opts.sections = opts.sections or {}
      opts.sections.lualine_x = opts.sections.lualine_x or {}
      table.insert(opts.sections.lualine_x, 1, {
        lsp.text,
        cond = function()
          return lsp.text() ~= ""
        end,
        color = lsp.color,
      })

      return opts
    end,
  },
}
