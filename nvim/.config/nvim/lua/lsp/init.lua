local M = {}

M.servers = {
  "lua_ls",
  "pyright",
  "marksman",
  "bashls",
  "ts_ls",
  "clangd",
  "svelte",
  "rust_analyzer",
}

function M.setup()
  -- Applies to every server; per-server settings below are merged on top
  vim.lsp.config("*", {
    capabilities = require("cmp_nvim_lsp").default_capabilities(),
  })

  for _, name in ipairs(M.servers) do
    local ok, cfg = pcall(require, "lsp." .. name)
    -- A file that returns nothing makes require() return `true`, so check the type
    if ok and type(cfg) == "table" then
      vim.lsp.config(name, cfg)
    end
  end

  vim.lsp.enable(M.servers)
end

return M
