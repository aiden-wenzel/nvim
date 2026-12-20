-- Purpose: Provide syntax highlighting.

return {
	'nvim-treesitter/nvim-treesitter',
	lazy = false,
	build = ':TSUpdate',
	config = function()
		require("nvim-treesitter").install({
			"vim",
			"vimdoc",
			"lua",
			"c",
			"cpp",
			"python",
			"julia",
			"html",
			"css",
			"javascript",
			"typescript",
		})

		vim.api.nvim_create_autocmd("FileType", {
			callback = function(args)
				-- pcall silently ignores filetypes that don't have a parser installed
				pcall(vim.treesitter.start, args.buf)
			end,
		})
	end,
}
