require("config.lazy")

-- Set tab width to 2 spaces
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

-- Smart indents
vim.opt.smartindent = true
vim.opt.autoindent = true

vim.opt.number = true         -- Shows the absolute line number for the current line
vim.opt.relativenumber = true -- Shows relative numbers for all other lines

vim.opt.completeopt = { "menuone", "noselect" }
