local nvlsp = require("nvchad.configs.lspconfig")

vim.lsp.config("*", {
	on_init = nvlsp.on_init,
	on_attach = nvlsp.on_attach,
	capabilities = nvlsp.capabilities,
})

vim.lsp.config("nixd", {
	cmd = { "nixd" },
	filetypes = { "nix" },
	root_markers = { "flake.nix", "default.nix", ".git" },
	settings = {
		nixd = {
			nixpkgs = {
				expr = "import <nixpkgs> { }",
			},
			formatting = {
				command = { "alejandra" },
			},
			options = {
				nixos = {
					expr = "(builtins.getFlake (builtins.toString ./.)).nixosConfigurations.XyrelTenz.options",
				},
				["home-manager"] = {
					expr = "(builtins.getFlake (builtins.toString ./.)).nixosConfigurations.XyrelTenz.options.home-manager.users.type.getSubOptions []",
				},
			},
		},
	},
})

local vue_language_server_path = vim.fn.stdpath("data")
	.. "/mason/packages/vue-language-server/node_modules/@vue/language-server"

vim.lsp.config("ts_ls", {
	filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
	on_attach = function(client, bufnr)
		client.server_capabilities.documentHighlightProvider = false
		nvlsp.on_attach(client, bufnr)
	end,
	init_options = {
		plugins = {
			{
				name = "@vue/typescript-plugin",
				location = vue_language_server_path,
				languages = { "vue" },
				configNamespace = "typescript",
			},
		},
	},
})

vim.lsp.config("vue_ls", {
	cmd = { "vue-language-server", "--stdio" },
	filetypes = { "vue" },
})

vim.lsp.config("cssls", {
	settings = {
		css = {
			validate = true,
			lint = {
				unknownAtRules = "ignore",
			},
		},
		scss = {
			validate = true,
			lint = {
				unknownAtRules = "ignore",
			},
		},
		less = {
			validate = true,
			lint = {
				unknownAtRules = "ignore",
			},
		},
	},
})

vim.lsp.config("tailwindcss", {
	settings = {
		tailwindCSS = {
			lint = {
				suggestCanonicalClasses = "ignore",
				invalidTailwindDirective = "ignore",
			},
		},
	},
})

vim.lsp.config("oxlint", {
	cmd = { "oxlint", "--lsp" },
	filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
})

local java_jdk_path = "/usr/lib/jvm/default"

vim.lsp.config("jdtls", {
	cmd = { "jdtls" },
	filetypes = { "java", "jproperties" },
	root_markers = {
		"pom.xml",
		"build.gradle",
		"build.gradle.kts",
		"settings.gradle",
		"settings.gradle.kts",
		"mvnw",
		"gradlew",
		".git",
	},
	settings = {
		java = {
			configuration = {
				runtimes = {
					{
						name = "JavaSE-21",
						path = java_jdk_path,
						default = true,
					},
				},
			},
		},
	},
})

-- Compose composables are PascalCase by convention; drop the IntelliJ naming warning
local function drop_kotlin_naming(diags)
	return vim.tbl_filter(function(d)
		return not (d.message or ""):match("^Function name .* should start with a lowercase letter")
	end, diags or {})
end

local kotlin_publish = vim.lsp.handlers["textDocument/publishDiagnostics"]
local kotlin_pull = vim.lsp.handlers["textDocument/diagnostic"]

vim.lsp.config("kotlin_lsp", {
	cmd = { "intellij-server", "--stdio" },
	handlers = {
		["textDocument/publishDiagnostics"] = function(err, result, ctx, config)
			if result then
				result.diagnostics = drop_kotlin_naming(result.diagnostics)
			end
			return kotlin_publish(err, result, ctx, config)
		end,
		["textDocument/diagnostic"] = function(err, result, ctx, config)
			if result and result.items then
				result.items = drop_kotlin_naming(result.items)
			end
			return kotlin_pull(err, result, ctx, config)
		end,
	},
	filetypes = { "kotlin" },
	root_markers = {
		"settings.gradle",
		"settings.gradle.kts",
		"pom.xml",
		"build.gradle",
		"build.gradle.kts",
		"workspace.json",
		"module.yaml",
		".git",
	},
})

vim.lsp.config("omnisharp", {
	settings = {
		FormattingOptions = {
			EnableEditorConfigSupport = true,
		},
		RoslynExtensionsOptions = {
			EnableAnalyzersSupport = true,
			EnableImportCompletion = true,
			AnalyzeOpenDocumentsOnly = true,
		},
	},
})

vim.lsp.config("rust_analyzer", {
	cmd = { "rust-analyzer" },

	root_dir = function(bufnr, on_dir)
		local filepath = vim.api.nvim_buf_get_name(bufnr)

		local cargo_registry = vim.fn.expand("~/.cargo/registry")
		local rustup_home = vim.fn.expand("~/.rustup")
		if
			vim.startswith(filepath, cargo_registry)
			or vim.startswith(filepath, rustup_home)
			or vim.startswith(filepath, "/rustc")
			or vim.startswith(filepath, "/nix/store")
		then
			local clients = vim.lsp.get_clients({ name = "rust_analyzer" })
			if #clients > 0 then
				on_dir(clients[1].config.root_dir)
				return
			end
			on_dir(vim.fn.getcwd())
			return
		end

		local root = vim.fs.root(bufnr, { "Cargo.toml", "rust-project.json", ".git" })

		local final_root = root or (filepath ~= "" and vim.fs.dirname(filepath)) or vim.fn.getcwd()
		if final_root then
			on_dir(final_root)
		end
	end,

	settings = {
		["rust-analyzer"] = {
			cargo = {
				allFeatures = true,
			},
			checkOnSave = true,
			check = {
				command = "clippy",
			},
		},
	},
})

vim.filetype.add({ extension = { slint = "slint" } })

vim.lsp.config("slint_lsp", {
	cmd = { "slint-lsp" },
	filetypes = { "slint" },
	root_markers = { ".git", "Cargo.toml" },
	on_attach = function(client, bufnr)
		vim.api.nvim_buf_create_user_command(bufnr, "SlintPreview", function()
			client:exec_cmd({
				title = "Slint Preview",
				command = "slint/showPreview",
				arguments = { vim.uri_from_bufnr(bufnr), "" },
			})
		end, { desc = "Open Slint live preview" })
		vim.keymap.set("n", "<leader>sp", "<cmd>SlintPreview<cr>", { buffer = bufnr, desc = "Slint live preview" })
	end,
})

vim.lsp.enable({
	"slint_lsp",
	"html",
	"cssls",
	"nixd",
	"ts_ls",
	"oxlint",
	"tailwindcss",
	"luals",
	"kotlin_lsp",
	"omnisharp",
	"gopls",
	"sqls",
	"vue_ls",
	"rust_analyzer",
	"clangd",
})

if vim.fn.executable("jdtls") == 1 then
	vim.lsp.enable("jdtls")
end

require("telescope").load_extension("projects")

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local bufnr = args.buf
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		if nvlsp.on_attach then
			nvlsp.on_attach(client, bufnr)
		end

		local opts = { buffer = bufnr }
		vim.keymap.set("n", "gd", function()
			local ok, err = pcall(vim.lsp.buf.definition)
			if not ok then
				vim.notify("LSP not ready yet: " .. tostring(err), vim.log.levels.WARN)
			end
		end, opts)

		vim.bo[bufnr].tagfunc = "v:lua.vim.lsp.tagfunc"
	end,
})
