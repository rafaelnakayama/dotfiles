vim.pack.add({
	{ src = 'https://github.com/kylechui/nvim-surround', version = vim.version.range('4.*') },
	{ src = 'https://github.com/lukas-reineke/indent-blankline.nvim' },
})

require("nvim-surround").setup()
require("ibl").setup()
