vim.pack.add({
	{ src = 'https://github.com/neovim/nvim-lspconfig' },
	{ src = 'https://github.com/folke/lazydev.nvim' },
	{ src = 'https://github.com/b0o/SchemaStore.nvim' },

	-- completion (1.* tags ship a prebuilt binary); blink finds friendly-snippets on its own

	{ src = 'https://github.com/rafamadriz/friendly-snippets' },
	{ src = 'https://github.com/saghen/blink.cmp', version = vim.version.range('1.*') },
})

require("blink.cmp").setup({
	completion = { documentation = { auto_show = true } },
})

-- warnings

-- jdtls: without a build file, each folder is its own project (not the whole git repo)
vim.lsp.config("jdtls", {
	root_dir = function(bufnr, on_dir)
		local fname = vim.api.nvim_buf_get_name(bufnr)
		on_dir(vim.fs.root(fname, { "pom.xml", "build.gradle", "build.gradle.kts", "settings.gradle", "settings.gradle.kts", "mvnw", "gradlew", "build.xml" })
			or vim.fs.dirname(fname))
	end,
})

-- lazydev teaches lua_ls about the vim.* api, for editing this config

require("lazydev").setup()

-- schemastore knows the keys of common files like package.json or docker-compose.yml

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
-- the full message, wrapped, under the cursor line only; other lines keep the underline and sign
vim.diagnostic.config({ virtual_lines = { current_line = true } })

-- every diagnostic of the open buffers in the quickfix list (]q / [q to walk it)
vim.keymap.set("n", "<leader>q", vim.diagnostic.setqflist, { desc = "Diagnostics to quickfix" })
