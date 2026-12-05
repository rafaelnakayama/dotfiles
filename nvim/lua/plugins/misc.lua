vim.pack.add({
	{ src = 'https://github.com/kylechui/nvim-surround', version = vim.version.range('4.*') },
	{ src = 'https://github.com/lukas-reineke/indent-blankline.nvim' },
	{ src = 'https://github.com/windwp/nvim-autopairs' },
	{ src = 'https://github.com/danymat/neogen' },
})

require("nvim-surround").setup()
require("ibl").setup()
require("nvim-autopairs").setup()

-- docstring skeleton for the function or class under the cursor; Tab jumps between its fields

require("neogen").setup({ snippet_engine = "nvim" })
vim.keymap.set("n", "<leader>nd", "<cmd>Neogen<cr>", { desc = "Generate docstring" })
