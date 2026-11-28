vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.expandtab = true -- Spaces instead of tabs
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2 -- Width of tab character

vim.opt.ignorecase = true -- Case insensitive search
vim.opt.smartcase = true -- Uppercase sensitive search

vim.opt.termguicolors = true -- 24-bit colors
vim.opt.signcolumn = "yes" -- Always show sign column

vim.opt.splitright = true -- V split right
vim.opt.splitbelow = true -- H split below

vim.opt.formatoptions:remove({ "r", "o" }) -- Do not continue comments on a new line

vim.opt.clipboard = "unnamedplus"
