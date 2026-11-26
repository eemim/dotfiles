return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").install({
      "lua", "vim", "vimdoc", "python", "bash", "markdown", "markdown_inline",
      "javascript", "typescript", "tsx", "html", "css",
      "c", "cpp", "svelte", "rust", "toml",
    })

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        -- pcall: silently skip filetypes with no parser installed
        if pcall(vim.treesitter.start, args.buf) then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
