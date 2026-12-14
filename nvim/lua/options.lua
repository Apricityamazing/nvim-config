-- Caches compiled lua modules for faster startup
vim.loader.enable()
-- mapleader must be set before plugins are loaded or wrong mapleader will be used
vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.g.have_nerd_font = true

-- Relative line numbers to make it easier to jump
vim.o.number = true
vim.o.relativenumber = true

-- Sync clipboard with OS clipboard
vim.schedule(function()
	vim.o.clipboard = "unnamedplus"
end)

vim.o.breakindent = true
-- Enable undo/redo changes even after closing and reopening a file
vim.o.undofile = true

-- Case-insensitive searching (escape this with \C or using capital letters in the search)
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = "yes"

-- Decreased update time
vim.o.updatetime = 250

-- Configure how new splits should be opened
vim.o.splitright = true
vim.o.splitbelow = true

vim.o.list = true
vim.opt.listchars = { tab = "  ", trail = ".", nbsp = "␣" }

-- Live previews of commands
vim.o.inccommand = "split"

-- Show which line cursor is on
vim.o.cursorline = true

-- Minimal number of lines to keep above and below the cursor
vim.o.scrolloff = 5

-- Make sure to confirm if performing something that would fail
vim.o.confirm = true

-- Fix tabs
vim.o.tabstop = 2
vim.o.softtabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = false
