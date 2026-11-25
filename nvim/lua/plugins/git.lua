vim.pack.add({
	{ src = 'https://github.com/lewis6991/gitsigns.nvim' },
	{ src = 'https://github.com/tpope/vim-fugitive' },
})

-- a hunk is one block of changed lines; these act on the hunk under the cursor.
-- whole-file git work (add, commit, push) goes through :Git from vim-fugitive

require("gitsigns").setup({
	on_attach = function(bufnr)
		local gitsigns = require("gitsigns")
		local function map(lhs, rhs, desc)
			vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
		end

		map("]c", function() gitsigns.nav_hunk("next") end, "Next hunk")
		map("[c", function() gitsigns.nav_hunk("prev") end, "Previous hunk")
		map("<leader>hs", gitsigns.stage_hunk, "Stage hunk")
		map("<leader>hr", gitsigns.reset_hunk, "Reset hunk")
		map("<leader>hp", gitsigns.preview_hunk, "Preview hunk")
		map("<leader>hb", function() gitsigns.blame_line({ full = true }) end, "Blame line")
	end,
})
