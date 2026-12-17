local ok, overrides = pcall(require, "configs.local")
local M = (ok and type(overrides) == "table") and overrides or {}

M.dotfiles_dir = M.dotfiles_dir or vim.env.XDG_CONFIG_HOME or vim.fn.expand("~/.config")
M.neorg_notes_dir = M.neorg_notes_dir or "~/notes"

if M.vimtex_view_method == nil then
	if vim.fn.has("mac") == 1 then
		M.vimtex_view_method = "skim"
	elseif vim.fn.has("unix") == 1 then
		M.vimtex_view_method = "zathura"
	end
end

return M
