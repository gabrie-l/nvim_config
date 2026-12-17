return {
	{
		"mrcjkb/rustaceanvim",
		version = "^5", -- Recommended
		lazy = false, -- This plugin is already lazy
		init = function()
			vim.g.rustaceanvim = function()
				local extension_path = vim.fn.stdpath("data") .. "/mason/packages/codelldb/extension/"
				local codelldb_path = extension_path .. "adapter/codelldb"
				local liblldb_path

				if vim.fn.has("mac") == 1 then
					liblldb_path = extension_path .. "lldb/lib/liblldb.dylib"
				elseif vim.fn.has("win32") == 1 then
					codelldb_path = extension_path .. "adapter/codelldb.exe"
					liblldb_path = extension_path .. "lldb/bin/liblldb.dll"
				else
					liblldb_path = extension_path .. "lldb/lib/liblldb.so"
				end

				local uv = vim.uv or vim.loop
				if uv.fs_stat(codelldb_path) and uv.fs_stat(liblldb_path) then
					local cfg = require("rustaceanvim.config")
					return {
						dap = {
							adapter = cfg.get_codelldb_adapter(codelldb_path, liblldb_path),
						},
					}
				end

				return {}
			end
		end,
	},

	{
		"rust-lang/rust.vim",
		ft = "rust",
		init = function()
			vim.g.rustfmt_autosave = 1
		end,
	},
}
