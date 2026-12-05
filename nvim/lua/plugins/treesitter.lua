vim.pack.add({
	{ src = 'https://github.com/nvim-treesitter/nvim-treesitter' },
})

require("nvim-treesitter").setup()

-- highlighting; checkmate also reads the markdown parsers, neotest the python one

require("nvim-treesitter").install({ "python", "java", "sql", "markdown", "markdown_inline" })

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "python", "java", "sql", "markdown" },
	callback = function() vim.treesitter.start() end,
})
