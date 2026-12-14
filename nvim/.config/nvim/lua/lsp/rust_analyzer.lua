return {
  settings = {
    ["rust-analyzer"] = {
      check = { command = "clippy" }, -- clippy lints on save instead of plain `cargo check`
      cargo = { allFeatures = true },
      procMacro = { enable = true },
      inlayHints = { closureReturnTypeHints = { enable = "with_block" } },
      diagnostics = { experimental = { enable = true } },
    },
  },
}
