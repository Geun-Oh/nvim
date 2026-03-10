require "nvchad.options"

local o = vim.o
local opt = vim.opt

o.clipboard = "unnamedplus"
o.cmdheight = 0
o.completeopt = "menu,menuone,noselect"
o.confirm = true
o.cursorline = true
o.ignorecase = true
o.inccommand = "split"
o.mouse = "a"
o.mousemodel = "popup_setpos"
o.mousescroll = "ver:3,hor:6"
o.laststatus = 3
o.pumheight = 12
o.relativenumber = true
o.scrolloff = 8
o.linespace = 2
o.sidescrolloff = 8
o.signcolumn = "yes"
o.showmode = false
o.smartcase = true
o.splitbelow = true
o.splitright = true
o.timeoutlen = 300
o.undofile = true
o.updatetime = 200
o.winbar = "%=%m %f"

opt.fillchars = { eob = " " }
