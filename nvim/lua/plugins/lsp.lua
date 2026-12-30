vim.pack.add({
	{ src = 'https://github.com/neovim/nvim-lspconfig' },
	{ src = 'https://github.com/folke/lazydev.nvim' },
	{ src = 'https://github.com/b0o/SchemaStore.nvim' },

	{ src = 'https://github.com/rafamadriz/friendly-snippets' },
	{ src = 'https://github.com/saghen/blink.cmp', version = vim.version.range('1.*') },
})

require("blink.cmp").setup({
	completion = { documentation = { auto_show = true } },
})

vim.lsp.config("jdtls", {
	root_dir = function(bufnr, on_dir)
		local fname = vim.api.nvim_buf_get_name(bufnr)
		on_dir(vim.fs.root(fname, { "pom.xml", "build.gradle", "build.gradle.kts", "settings.gradle", "settings.gradle.kts", "mvnw", "gradlew", "build.xml" })
			or vim.fs.dirname(fname))
	end,
})

require("lazydev").setup()

vim.lsp.config("jsonls", {
	settings = {
		json = { schemas = require("schemastore").json.schemas(), validate = { enable = true } },
	},
})
vim.lsp.config("yamlls", {
	settings = {
		yaml = { schemaStore = { enable = false, url = "" }, schemas = require("schemastore").yaml.schemas() },
	},
})

vim.lsp.enable({ "basedpyright", "jdtls", "lua_ls", "clangd", "zls", "sqls", "jsonls", "yamlls" })
vim.diagnostic.config({ virtual_lines = { current_line = true } })

vim.keymap.set("n", "<leader>q", vim.diagnostic.setqflist, { desc = "Diagnostics to quickfix" })
