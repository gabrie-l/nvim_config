local keymap = vim.keymap.set
-- General keymaps --
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
keymap("n", "<C-c>", 'ggVG"+y', { desc = "Copy whole file to system clipboard" })
keymap("n", "<leader>o", "o<Esc>", { desc = "Add line under cursor" })
keymap("n", "<leader>O", "O<Esc>", { desc = "Add line over cursor" })

-- Move lines (works with Alt/Meta on all OSes, plus macOS Option-Unicode keys)
keymap("n", "<M-j>", "<cmd>m .+1<cr>==", { desc = "Move Down" })
keymap("n", "<M-k>", "<cmd>m .-2<cr>==", { desc = "Move Up" })
keymap("i", "<M-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
keymap("i", "<M-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
keymap("v", "<M-j>", ":m '>+1<cr>gv=gv", { desc = "Move Down" })
keymap("v", "<M-k>", ":m '<-2<cr>gv=gv", { desc = "Move Up" })

keymap("n", "<C-s>", "<cmd>w<CR>", { desc = "Save file" })
keymap("i", "<C-s>", "<C-o><cmd>w<CR>", { desc = "Save file in insert mode" })
keymap("n", "<leader>fm", function()
	require("conform").format({ lsp_format = "fallback" })
end, { desc = "Format file" })

-- Tabs --
keymap("n", "<M-t>", ":tabnew<CR>", { desc = "Create new tab" })
keymap("n", "<M-q>", ":tabclose<CR>", { desc = "Close tab" })
keymap("n", "<M-l>", ":+tabnext<CR>", { desc = "Move to right tab" })
keymap("n", "<M-h>", ":-tabnext<CR>", { desc = "Move to left tab" })
keymap("n", "<M-o>", ":tabonly<CR>", { desc = "Close all tabs but current one" })

-- macOS Option-key Unicode equivalents (when Option isn't configured as Alt)
if vim.fn.has("mac") == 1 then
	keymap("n", "∆", "<cmd>m .+1<cr>==", { desc = "Move Down" }) -- alt + j
	keymap("n", "˚", "<cmd>m .-2<cr>==", { desc = "Move Up" }) -- alt + k
	keymap("i", "∆", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
	keymap("i", "˚", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
	keymap("v", "∆", ":m '>+1<cr>gv=gv", { desc = "Move Down" }) -- alt + j
	keymap("v", "˚", ":m '<-2<cr>gv=gv", { desc = "Move Up" }) -- alt + k
	keymap("n", "†", ":tabnew<CR>", { desc = "Create new tab" }) -- alt + t
	keymap("n", "œ", ":tabclose<CR>", { desc = "Close tab" }) -- alt + q
	keymap("n", "¬", ":+tabnext<CR>", { desc = "Move to right tab" }) -- alt + l
	keymap("n", "˙", ":-tabnext<CR>", { desc = "Move to left tab" }) -- alt + h
	keymap("n", "ø", ":tabonly<CR>", { desc = "Close all tabs but current one" }) -- alt + o
end
