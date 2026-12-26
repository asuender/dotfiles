-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.g.lazyvim_rust_diagnostics = "rust-analyzer"
vim.g.lazyvim_python_lsp = "ty"

-- Show tabs as blank space instead of Neovim's default ">"
vim.opt.listchars = { tab = "  ", trail = "-", nbsp = "+" }

-- Don't flash pending keys (e.g. "gk", from LazyVim's j/k mappings) in the bottom right
vim.opt.showcmd = false
