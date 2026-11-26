local map = vim.keymap.set

-- Buffers
map("n", "<leader>bw", ":w<CR>", { desc = "Write buffer" })
map("n", "<S-Tab>", ":bprevious<CR>", { desc = "Previous buffer" })
map("n", "<Tab>", ":bnext<CR>", { desc = "Next buffer" })

local function smart_buffer_delete()
	local bufnr = vim.api.nvim_get_current_buf()

	if vim.bo[bufnr].modified then
		local choice = vim.fn.confirm(
			"Buffer has unsaved changes.",
			"&Delete (discard changes)\n&Save and delete\n&Cancel",
			3
		)

		if choice == 2 then
			local ok, err = pcall(vim.cmd, "write")
			if not ok then
				vim.notify("Could not save: " .. tostring(err), vim.log.levels.ERROR)
				return -- keep the buffer if saving failed
			end
		elseif choice ~= 1 then
			return -- Cancel, Esc, or Ctrl-C
		end
	end

	-- Only buffer left: delete it and let nvim show an empty one
	if #vim.fn.getbufinfo({ buflisted = 1 }) <= 1 then
		vim.cmd("bdelete! " .. bufnr)
		return
	end

	-- Otherwise switch to the previous buffer first (keeps the window layout), then delete
	vim.cmd("bprevious")
	vim.cmd("bdelete! " .. bufnr)
end

map("n", "<leader>bq", smart_buffer_delete, { desc = "Delete buffer safely" })

-- Buffer format
map("n", "<leader>bf", function()
	require("conform").format({ async = true, lsp_format = "fallback" }, function(err, did_edit)
		if err then
			vim.notify("Format failed: " .. tostring(err), vim.log.levels.ERROR)
		elseif did_edit then
			vim.notify("Formatted!", vim.log.levels.INFO)
		else
			vim.notify("Already formatted", vim.log.levels.INFO)
		end
	end)
end, { desc = "Format current file" })

-- Toggle inlay hints
map("n", "<leader>ih", function()
	vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "Toggle inlay hints" })

-- Better window navigation
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

-- Telescope keymaps
map("n", "<leader>ff", require("telescope.builtin").find_files, { desc = "Find Files" })
map("n", "<leader>fg", require("telescope.builtin").live_grep, { desc = "Live Grep" })
map("n", "<leader>fb", require("telescope.builtin").buffers, { desc = "Buffers" })
map("n", "<leader>fh", require("telescope.builtin").help_tags, { desc = "Help Tags" })
map("n", "<leader>gs", require("telescope.builtin").git_status, { desc = "Git Status" })

-- Dashboard
map("n", "<leader>db", ":Dashboard<CR>", { desc = "Dashboard" })

-- Wrap toggle
map("n", "<leader>w", ":set wrap!<CR>", { desc = "Wrap/Un-wrap" })

-- mini
map("n", "<leader>e", ":lua MiniFiles.open()<CR>", { desc = "Open mini"})
