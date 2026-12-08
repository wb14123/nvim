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
    opts = {
      -- Show additions in the old-state buffer as deletions (see
      -- :h diffview-config-enhanced_diff_hl). Without this both sides of a
      -- side-by-side diff use DiffAdd, so removed lines look green.
      enhanced_diff_hl = true,
    },
  },
}
