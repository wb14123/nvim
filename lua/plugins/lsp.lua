return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        rust_analyzer = { mason = false },
        vtsls = { mason = false },
        -- tailwindcss is deliberately absent. nvim-lspconfig enables it for
        -- Markdown buffers too, and its before_init walks the whole project
        -- root looking for CSS files, which blocks Neovim for seconds on every
        -- Markdown open. `enabled = false` also keeps mason-lspconfig's
        -- automatic_enable from turning it on again.
        tailwindcss = { enabled = false },
        -- JetBrains' official Kotlin server. Not in mason, so it must be on PATH.
        -- workspace_required keeps it from starting for .kt files outside a
        -- Gradle/Maven root, where it cannot resolve anything anyway.
        -- LazyVim's lang.kotlin extra would also add kotlin_language_server,
        -- so enable one of the two, not both.
        kotlin_lsp = { mason = false, workspace_required = true },
      },
    },
  },
}
