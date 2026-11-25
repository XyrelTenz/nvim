local options = {
	formatters_by_ft = {
		lua = { "stylua" },
		css = { "oxfmt" },
		html = { "oxfmt" },
		javascript = { "oxfmt" },
		javascriptreact = { "oxfmt" },
		json = { "oxfmt" },
		jsonc = { "oxfmt" },
		typescript = { "oxfmt" },
		typescriptreact = { "oxfmt" },
		vue = { "oxfmt" },
		go = { "gofmt" },
		sql = { "sqlfmt", "sql-formatter" },
		rust = { "rustfmt" },
		toml = { "tombi" },
		cpp = { "clang-format" },
		nix = { "alejandra" },
		java = { "google-java-format" },
		kotlin = { "ktfmt" },
		cs = { "csharpier" },
		slint = { "slint_fmt" },
	},

	formatters = {
		slint_fmt = {
			command = "slint-lsp",
			args = { "format", "-i", "$FILENAME" },
			stdin = false,
		},
	},

	format_on_save = {
		timeout_ms = 2000,
		lsp_format = "fallback",
	},
}

return options
