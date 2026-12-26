-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("n", "<leader>bb", function() Snacks.picker.buffers() end, { desc = "Open Buffers" })
vim.keymap.set("n", "<S-Tab>", "<cmd>bprevious<cr>", { desc = "Previous Buffer" })

-- ö opens or focuses the terminal; öö hides it from inside (a single ö can still be typed there)
local function toggle_terminal() Snacks.terminal.focus() end
vim.keymap.set("n", "ö", toggle_terminal, { desc = "Toggle Terminal" })
vim.keymap.set("t", "öö", toggle_terminal, { desc = "Toggle Terminal" })

-- ä jumps back to the previously open file
vim.keymap.set("n", "ä", "<cmd>e #<cr>", { desc = "Switch to Other File" })
