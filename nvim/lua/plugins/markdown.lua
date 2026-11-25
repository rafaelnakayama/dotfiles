-- checkmate is pre-1.0, so pinned to a minor version

vim.pack.add({
	{ src = 'https://github.com/MeanderingProgrammer/render-markdown.nvim' },
	{ src = 'https://github.com/bngarren/checkmate.nvim', version = vim.version.range('0.12.*') },
})

require("render-markdown").setup()

-- todo lists in todo.md, TODO.md or *.todo files; keymaps live under <leader>T

require("checkmate").setup()
