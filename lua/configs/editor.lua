vim.diagnostic.config({
	update_in_insert = true,
	virtual_text = {
		spacing = 4,
		source = "if_many",
		prefix = "●",
	},
	severity_sort = true,
})

vim.filetype.add({
	extension = {
		js = "javascriptreact",
		ts = "typescriptreact",
	},
})

-- MangoWM .conf files: use the treesitter ini parser
vim.filetype.add({
	extension = { conf = "ini" },
	pattern = { [".*/mango/.*%.conf"] = "ini" },
})
vim.api.nvim_create_autocmd("FileType", {
	pattern = "ini",
	callback = function(args)
		pcall(vim.treesitter.start, args.buf, "ini")
	end,
})
