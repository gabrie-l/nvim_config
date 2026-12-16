return {
	"mfussenegger/nvim-lint",
	config = function()
		local lint = require("lint")
		lint.linters_by_ft = {
			python = { "pylint" },
			bash = { "shellcheck" },
			lua = { "selene" },
			yaml = { "yamllint" },
			markdown = { "vale" },
			text = { "vale" },
			norg = { "vale" },
			tex = { "vale" },
		}
	end,
}
