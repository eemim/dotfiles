return {
	"nvim-mini/mini.surround",
	version = false,
	event = "VeryLazy",
	opts = {
		mappings = {
			add = "ms", -- visual mode: select text, then ms)  |  normal mode: ms + motion + char
			delete = "md", -- md)  deletes the surrounding ( )
			replace = "mr", -- mr)"  turns ( ) into " "
			-- disable the rest so they don't take over the "s" key
			find = "",
			find_left = "",
			highlight = "",
			update_n_lines = "",
		},
	},
}
