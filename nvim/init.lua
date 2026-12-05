-- when running this init.lua for the first time do: 
--
--	macos:
--
-- 	'brew install ripgrep fd' 
-- 	'brew install tree-sitter-cli'
-- 	'brew install basedpyright jdtls'
-- 	'brew install sqlcmd libpq && brew link --force libpq'
-- 	'brew install ruff google-java-format sql-formatter'
-- 	'brew install lua-language-server zls yaml-language-server vscode-langservers-extracted'
-- 	'brew install go && GOBIN=~/.local/bin go install github.com/sqls-server/sqls@latest'
--
-- 	'brew install node' (markdown-preview builds its browser app with npm)
--
-- 	clangd comes with the Xcode Command Line Tools ('xcode-select --install')

vim.opt.confirm = true
vim.opt.number = true

-- looks, from github.com/ngscheurich/nvim-from-scratch

vim.opt.cursorline = true
vim.opt.showmode = false
vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 8

-- space is the <leader> key used by the keymaps in lua/

vim.g.mapleader = " "

-- each module adds its own plugins with vim.pack.add, then configures them
-- ui first so the colorscheme is set before lualine picks its theme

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
