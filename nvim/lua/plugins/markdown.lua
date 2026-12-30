vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "markdown-preview.nvim" and (kind == "install" or kind == "update") then
			local res = vim.system({ "npm", "install" }, { cwd = ev.data.path .. "/app" }):wait()
			if res.code ~= 0 then
				vim.notify("markdown-preview: npm install failed\n" .. res.stderr, vim.log.levels.ERROR)
			end
		end
	end,
})

vim.pack.add({
	{ src = 'https://github.com/iamcco/markdown-preview.nvim' },
	{ src = 'https://github.com/bngarren/checkmate.nvim', version = vim.version.range('0.12.*') },
})

require("checkmate").setup()
