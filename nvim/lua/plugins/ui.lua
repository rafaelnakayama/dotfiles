vim.pack.add({
	{ src = 'https://github.com/nvim-tree/nvim-web-devicons' },
	{ src = 'https://github.com/nvim-tree/nvim-tree.lua' },
	{ src = 'https://github.com/folke/tokyonight.nvim' },
	{ src = 'https://github.com/iruzo/matrix-nvim' },
	{ src = 'https://github.com/nvim-lualine/lualine.nvim' },
})

-- matrix with distinct greens on pure black; these only apply when matrix loads
-- to go back to the previous look, swap the colorscheme line below for
-- vim.cmd.colorscheme("tokyonight-night")

vim.api.nvim_create_autocmd("ColorScheme", {
	pattern = "matrix",
	callback = function()
		local hl = function(groups, opts)
			for _, g in ipairs(groups) do vim.api.nvim_set_hl(0, g, opts) end
		end

		hl({ "Normal", "NormalNC", "NormalFloat", "SignColumn", "NvimTreeNormal", "NvimTreeNormalNC", "EndOfBuffer" }, { fg = "#9fdf9f", bg = "#000000" })
		hl({ "CursorLine" }, { bg = "#0a140a" })
		hl({ "Keyword", "Statement", "Conditional", "Repeat", "@keyword", "@keyword.function", "@keyword.return", "@keyword.import", "@conditional", "@repeat" }, { fg = "#4caf50" })
		hl({ "Function", "@function", "@function.call", "@function.method", "@function.method.call", "@function.builtin" }, { fg = "#87af5f" })
		hl({ "String", "@string" }, { fg = "#d7ff87" })
		hl({ "Type", "@type", "@type.builtin", "@constructor" }, { fg = "#2fd5a0" })
		hl({ "Constant", "Number", "Boolean", "@constant", "@number", "@boolean", "@constant.builtin" }, { fg = "#5fffaf" })
		hl({ "Comment", "@comment" }, { fg = "#6b7a3a", italic = true })
		hl({ "DiagnosticError" }, { fg = "#ff5f5f" })
		hl({ "DiagnosticWarn" }, { fg = "#ffaf00" })
	end,
})

vim.cmd.colorscheme("matrix")

-- no folder arrows; the open/closed folder icon already shows the state

require("nvim-tree").setup({
	renderer = { icons = { show = { folder_arrow = false } } },
})

-- one statusline for all splits; icons come from nvim-web-devicons

require("lualine").setup({
	options = {
		globalstatus = true,
		component_separators = "│",
		section_separators = "",
	},
})
