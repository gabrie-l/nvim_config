return {
	"stevearc/conform.nvim",
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			python = { "black" },
			bash = { "beautysh" },
			zsh = { "beautysh" },
			markdown = { "prettier" },
			yaml = { "prettier" },
			json = { "prettier" },
		},
		format_on_save = {
			timeout_ms = 2000,
			lsp_format = "fallback",
		},
	},
}
