local opt = vim.opt

opt.number = true

opt.tabstop = 2
opt.softtabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.splitright = true
opt.splitbelow = true
-- opt.termguicolors = true

vim.opt.clipboard = "unnamedplus"
-- Clipboard setup for WSL / Linux
--if vim.fn.executable("clip.exe") == 1 then
--  vim.opt.clipboard = "unnamedplus"
--else
--  vim.opt.clipboard = ""
--end
opt.wildmode = "noselect:lastused,full"
opt.wildoptions = "pum"

vim.api.nvim_create_autocmd("CmdlineChanged", {
	pattern = ":", -- only for ":" commands; use { ":", "/", "?" } to include search too
	callback = function()
		vim.fn.wildtrigger()
	end,
})

-- Keep Up/Down for command history instead of moving through the popup
vim.keymap.set("c", "<Up>", "<C-U><Up>")
vim.keymap.set("c", "<Down>", "<C-U><Down>")
