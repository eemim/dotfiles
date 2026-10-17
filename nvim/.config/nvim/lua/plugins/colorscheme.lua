return {
	"ellisonleao/gruvbox.nvim",
	lazy = false,
	priority = 1000, -- load before other plugins so highlights are set early
	config = function()
		require("gruvbox").setup({
			contrast = "hard", -- "hard", "soft", or "" for the default medium
			-- transparent_mode = true
		})
		vim.o.background = "dark"
		vim.cmd.colorscheme("gruvbox")
	end,
}
