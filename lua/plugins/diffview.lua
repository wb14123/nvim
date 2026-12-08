return {
  {
    -- Maintained fork of sindrets/diffview.nvim. The original is unmaintained
    -- and can only show one-sided (added/deleted) files with an empty pane
    -- next to them.
    "dlyongemallo/diffview-plus.nvim",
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
      -- Files that exist on one side only (added/untracked/deleted) get a
      -- single window with the existing content, instead of a second window
      -- for the empty side. "raw" = plain window, no diff highlights/folds.
      view = { one_sided_layout = "raw" },
    },
  },
}
