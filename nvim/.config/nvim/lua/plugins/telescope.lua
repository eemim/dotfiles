return {
	"nvim-telescope/telescope.nvim",
	branch = "master",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		local actions = require("telescope.actions")

		require("telescope").setup({
			defaults = {
				selection_caret = "➤ ",
				path_display = { "smart" },
				mappings = {
					i = {
						["<C-j>"] = actions.move_selection_next,
						["<C-k>"] = actions.move_selection_previous,
						-- ["<C-q>"] = actions.send_to_qflist + actions.open_qflist,
					},
					n = {
						["q"] = actions.close,
					},
				},
			},
			pickers = {
				find_files = { theme = "dropdown" },
				buffers = { show_all_buffers = true },
			},
		})
	end,
}
