return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",

		dependencies = {
			{ "nvim-treesitter/nvim-treesitter-textobjects", branch = "main" },
		},

		config = function()
			require("nvim-treesitter").setup()

			require("nvim-treesitter").install({
				"bash",
				"c",
				"cpp",
				"json",
				"latex",
				"lua",
				"markdown",
				"markdown_inline",
				"ninja",
				"python",
				"query",
				"rst",
				"rust",
				"toml",
				"vim",
				"vimdoc",
				"yaml",
			})

			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("TreesitterStart", { clear = true }),
				pattern = {
					"bash",
					"c",
					"cpp",
					"help",
					"json",
					"lua",
					"markdown",
					"ninja",
					"norg",
					"plaintex",
					"python",
					"query",
					"rst",
					"rust",
					"sh",
					"tex",
					"toml",
					"vim",
					"yaml",
					"zsh",
				},
				callback = function(args)
					pcall(vim.treesitter.start, args.buf)
				end,
			})
		end,
	},
}
