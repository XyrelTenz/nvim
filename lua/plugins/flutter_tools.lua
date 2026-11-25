return {
	{
		"nvim-flutter/flutter-tools.nvim",
		lazy = false,
		dependencies = {
			"nvim-lua/plenary.nvim",
			"stevearc/dressing.nvim",
		},
		config = function()
			local nvlsp = require("nvchad.configs.lspconfig")

			local flutter_bin = vim.fn.exepath("flutter")
			local dart_bin = vim.fn.exepath("dart")

			if flutter_bin == "" or dart_bin == "" then
				vim.notify("Flutter or Dart is not available in PATH.", vim.log.levels.ERROR)
				return
			end

			require("flutter-tools").setup({
				flutter_path = flutter_bin,
				fvm = false,

				ui = {
					border = "rounded",
				},

				decorations = {
					statusline = {
						app_version = true,
						device = true,
					},
				},

				debugger = {
					enabled = false,
				},

				widget_guides = {
					enabled = true,
					markers = {
						bottom = "└",
						middle = "├",
						vertical = "┆",
						horizontal = "┄",
					},
				},

				closing_tags = {
					highlight = "Comment",
					prefix = "//",
					enabled = true,
				},

				dev_log = {
					enabled = true,
					filter = nil,
					open_cmd = "15split",
				},

				outline = {
					auto_open = false,
					open_cmd = "100vnew",
				},

				dev_tools = {
					autostart = false,
					auto_open_browser = false,
				},

				lsp = {
					cmd = {
						dart_bin,
						"language-server",
						"--protocol=lsp",
					},

					capabilities = nvlsp.capabilities,
					on_attach = nvlsp.on_attach,

					settings = {
						showTodos = true,
						completeFunctionCalls = true,
						renameFilesWithClasses = "prompt",
						updateImportsOnRename = true,
					},
				},
			})

			vim.api.nvim_create_autocmd("BufWritePre", {
				pattern = "*.dart",
				callback = function()
					vim.lsp.buf.format({ async = false })
				end,
			})
		end,
	},

	{
		"sidlatau/flutter-icons.nvim",
		lazy = false,
		dependencies = {
			"folke/snacks.nvim",
		},
		opts = {
			virtual_text = false,
		},
		config = function(_, opts)
			require("flutter-icons").setup(opts)
		end,
	},
}
