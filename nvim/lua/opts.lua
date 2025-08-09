vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = false
vim.opt.wrap = false
vim.opt.scrolloff = 10
vim.opt.sidescrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.winborder = "rounded"

-- indentation
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.autoindent = true
vim.opt.tabstop = 2

-- visual settings
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.colorcolumn = "100"
vim.opt.showmatch = true
vim.opt.matchtime = 1
vim.opt.completeopt = "menuone,noinsert,noselect"
vim.opt.showmode = true
vim.opt.pumheight = 10
vim.opt.pumblend = 10
vim.opt.winblend = 0
vim.opt.conceallevel = 0
vim.opt.concealcursor = ""
vim.opt.lazyredraw = true
vim.opt.synmaxcol = 300

-- file handling
vim.opt.updatetime = 300
vim.opt.swapfile = false
vim.opt.undofile = true
vim.opt.undodir = vim.fn.expand("~/.vim/undodir")
vim.opt.autoread = true

--behavior settings
vim.opt.hidden = yes -- Read hidden files
vim.opt.encoding = "UTF-8"

-- cursor settings
-- I messed up so I will check this out later.
-- TODO : Blinking cursor.

-- folding settings
vim.opt.foldmethod = "expr"
-- vim.wo.vim.foldexpr = "v:lua.vim.treesitter.foldexpr()" -- Uses Treesitter to fold ???
vim.opt.foldlevel = 99

-- split behavior
vim.opt.splitbelow = true
vim.opt.splitright = true

vim.cmd("set completeopt+=noselect")
