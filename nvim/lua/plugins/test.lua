-- pytest from inside neovim; needs pytest in the project's venv (plenary comes from telescope.lua)

vim.pack.add({
	{ src = 'https://github.com/nvim-neotest/nvim-nio' },
	{ src = 'https://github.com/nvim-neotest/neotest' },
	{ src = 'https://github.com/nvim-neotest/neotest-python' },
})

local neotest = require("neotest")

neotest.setup({
	adapters = { require("neotest-python")({ runner = "pytest" }) },
})

vim.keymap.set("n", "<leader>tt", function() neotest.run.run() end, { desc = "Test: run nearest" })
vim.keymap.set("n", "<leader>tf", function() neotest.run.run(vim.fn.expand("%")) end, { desc = "Test: run file" })
vim.keymap.set("n", "<leader>tl", function() neotest.run.run_last() end, { desc = "Test: rerun last" })
vim.keymap.set("n", "<leader>to", function() neotest.output.open({ enter = true }) end, { desc = "Test: show output" })
vim.keymap.set("n", "<leader>ts", function() neotest.summary.toggle() end, { desc = "Test: toggle summary" })
