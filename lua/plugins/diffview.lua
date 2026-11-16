return {
  {
    "sindrets/diffview.nvim",
    -- The commands must be declared here so lazy.nvim creates stubs at startup.
    -- That is what makes `nvim -c DiffviewOpen` work from the command line.
    cmd = {
      "DiffviewOpen",
      "DiffviewClose",
      "DiffviewToggleFiles",
      "DiffviewFocusFiles",
      "DiffviewFileHistory",
      "DiffviewRefresh",
    },
    opts = {},
  },
}
