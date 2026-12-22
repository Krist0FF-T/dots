
vim.opt.cmdheight = 0
vim.opt.laststatus = 0
vim.opt.showmode = false

vim.opt.title = true

vim.opt.ignorecase = true

vim.opt.smartindent = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.expandtab = true

vim.opt.cursorline = true
vim.opt.ruler = false
vim.opt.list = true -- invisible characters

vim.opt.statuscolumn = "%s%=%{v:virtnum == 0 ? (v:relnum == 0 ? v:lnum : v:relnum) : '↪'} "
vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.numberwidth = 2
vim.opt.signcolumn = "yes"

vim.opt.sidescrolloff = 8
vim.opt.scrolloff = 6
vim.opt.winborder = "single"

vim.opt.confirm = true

vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true
vim.opt.breakindentopt = "shift:2"

vim.opt.swapfile = false
vim.opt.undofile = true
vim.opt.exrc = true -- source .nvim.lua

