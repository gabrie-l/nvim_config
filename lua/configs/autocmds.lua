local autocmd = vim.api.nvim_create_autocmd
local general = vim.api.nvim_create_augroup("General", { clear = true })

autocmd("TextYankPost", {
	group = general,
	callback = function()
		vim.hl.on_yank({ timeout = 200 })
	end,
})

autocmd({ "FocusLost", "BufLeave", "BufWinLeave", "InsertLeave" }, {
	group = general,
	callback = function(args)
		local bo = vim.bo[args.buf]
		if
			bo.modified
			and bo.modifiable
			and not bo.readonly
			and bo.filetype ~= ""
			and bo.buftype == ""
			and vim.api.nvim_buf_get_name(args.buf) ~= ""
		then
			vim.api.nvim_buf_call(args.buf, function()
				vim.cmd("silent! update")
			end)
		end
	end,
	desc = "Auto Save",
})

autocmd("BufWritePost", {
	group = general,
	callback = function()
		require("lint").try_lint()
	end,
})
