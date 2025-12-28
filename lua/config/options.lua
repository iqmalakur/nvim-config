vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.opt.number = true
vim.opt.relativenumber = true

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- enable 24-bit colour
vim.opt.termguicolors = true

-- indentation
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

-- clipboard system
vim.opt.clipboard = "unnamedplus"

-- mouse support
vim.opt.mouse = "a"

-- non-active suspend
vim.api.nvim_set_keymap("n", "<C-Z>", "<Nop>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("i", "<C-Z>", "<Nop>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("v", "<C-Z>", "<Nop>", { noremap = true, silent = true })
