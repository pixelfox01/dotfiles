vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.g.have_nerd_font = true

vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "yes"
vim.o.wrap = false
vim.o.shiftwidth = 4
vim.o.cursorline = true
vim.o.undofile = true
vim.o.showmode = false
vim.o.updatetime = 250
vim.o.timeoutlen = 300
vim.o.scrolloff = 12
vim.o.winborder = "rounded"
vim.o.breakindent = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.confirm = true
vim.o.list = true

vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

vim.schedule(function()
  vim.o.clipboard = "unnamedplus"
end)

