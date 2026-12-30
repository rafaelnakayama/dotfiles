vim.opt.confirm = true
vim.opt.number = true

vim.opt.cursorline = true
vim.opt.showmode = false
vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 8

vim.g.mapleader = " "

require("plugins.ui")
require("plugins.telescope")
require("plugins.treesitter")
require("plugins.lsp")
require("plugins.test")
require("plugins.format")
require("plugins.git")
require("plugins.markdown")
require("plugins.misc")
require("config.run")
