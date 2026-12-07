return {
  -- Darcula, copied from the local IntelliJ installation (hand written, no plugin):
  --   lua/themes/jb-darcula/   palette + highlight groups
  --   colors/jb-darcula.lua    :colorscheme entry point
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "jb-darcula",
    },
  },

  -- keep kanagawa installed as an alternative: :colorscheme kanagawa-dragon
  {
    "rebelot/kanagawa.nvim",
    opts = {
      undercurl = false, -- use underline for terminals without undercurl support
    },
  },
}
