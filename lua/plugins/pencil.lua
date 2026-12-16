return {
	"preservim/vim-pencil",

	init = function()
		-- Prefer soft wrapping for prose.
		vim.g["pencil#wrapModeDefault"] = "soft"

		-- Don't automatically reformat hard-wrapped prose.
		vim.g["pencil#autoformat"] = 0

		-- Allow h/l to cross soft/hard line boundaries naturally.
		vim.g["pencil#cursorwrap"] = 1

		-- Hide Markdown markup such as * and _ when supported.
		vim.g["pencil#conceallevel"] = 3
		vim.g["pencil#concealcursor"] = "c"
	end,

	config = function()
		local group = vim.api.nvim_create_augroup("Pencil", { clear = true })

		vim.api.nvim_create_autocmd("FileType", {
			group = group,
			pattern = {
				"markdown",
				"mkd",
				"text",
				"tex",
				"rst",
				"asciidoc",
			},
			callback = function()
				vim.fn["pencil#init"]({
					wrap = "soft",
				})

				-- Writing-friendly buffer settings.
				vim.opt_local.wrap = true
				vim.opt_local.linebreak = true
				vim.opt_local.breakindent = true

				-- Spell checking for prose.
				vim.opt_local.spell = true
				vim.opt_local.spelllang = "en_us"

				-- Use absolute line numbers for prose.
				vim.opt_local.number = true
				vim.opt_local.relativenumber = false
			end,
		})
	end,
}
