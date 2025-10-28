require "nvchad.options"

-- add yours here!

-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!

local opt = vim.opt

opt.expandtab = true -- use spaces instead of tabs
opt.relativenumber = true -- show relative line numbers
opt.wrap = false -- disable line wrapping
opt.whichwrap = "b,s"

opt.foldmethod = "expr"
opt.foldexpr = "nvim_treesitter#foldexpr()"
opt.foldlevel = 99 -- start with all folds open
