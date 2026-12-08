return {
  -- LazyVim ships no Kotlin parser; opts_extend on its spec merges this list
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "kotlin" } },
  },
}
