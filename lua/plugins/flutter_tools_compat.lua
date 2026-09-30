local compat = require("configs.flutter_tools_compat")

return {
	{
		"nvim-flutter/flutter-tools.nvim",
		init = function()
			vim.api.nvim_create_autocmd("User", {
				pattern = "LazyLoad",
				callback = function()
					if package.loaded["flutter-tools"] then compat.patch() end
				end,
			})
		end,
	},
}
