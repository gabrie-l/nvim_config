return {
	{
		"mason-org/mason.nvim",
		lazy = false,
		opts = {},
	},
	{
		"neovim/nvim-lspconfig",
		lazy = false,
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
		},
		config = function()
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			-- Merged into every server's config so cmp gets LSP completions.
			vim.lsp.config("*", {
				capabilities = capabilities,
			})

			-- Attach bashls to zsh files (e.g. .zshrc) as well as bash/sh.
			vim.lsp.config("bashls", {
				filetypes = { "bash", "sh", "zsh" },
			})

			-- Stop lua_ls from warning about the global `vim`.
			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						diagnostics = { globals = { "vim" } },
					},
				},
			})

			-- Markdown LSP (heading/link navigation, completions, and diagnostics).
			vim.lsp.config("marksman", {
				filetypes = { "markdown", "markdown.mdx", "mkd" },
				root_markers = { ".marksman.toml", ".git" },
			})

			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("UserLspKeymaps", { clear = true }),
				callback = function(args)
					local map = function(lhs, rhs, desc)
						vim.keymap.set("n", lhs, rhs, { buffer = args.buf, silent = true, desc = desc })
					end

					map("gD", vim.lsp.buf.declaration, "LSP declaration")
					map("gd", vim.lsp.buf.definition, "LSP definition")
					map("K", vim.lsp.buf.hover, "LSP hover")
					map("gi", vim.lsp.buf.implementation, "LSP implementation")
					map("<leader>ls", vim.lsp.buf.signature_help, "LSP signature help")
					map("<leader>D", vim.lsp.buf.type_definition, "LSP type definition")
					map("<leader>ca", vim.lsp.buf.code_action, "LSP code action")
					map("grr", vim.lsp.buf.references, "LSP references")
					map("<leader>rn", vim.lsp.buf.rename, "LSP rename")
				end,
			})
		end,
	},
	{
		"mason-org/mason-lspconfig.nvim",
		lazy = false,
		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
		},
		opts = {
			ensure_installed = { "clangd", "pyright", "bashls", "lua_ls", "marksman" },
		},
	},
}
