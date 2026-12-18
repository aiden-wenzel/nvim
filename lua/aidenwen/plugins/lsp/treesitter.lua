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
	end
}
