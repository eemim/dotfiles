require("config.lazy")
require("config.options")
require("config.keymaps")
require("lsp").setup()

vim.diagnostic.config({ virtual_lines = true })
vim.lsp.inlay_hint.enable(true)

-- python3 host
-- vim.g.python3_host_prog = "/usr/bin/python3"
