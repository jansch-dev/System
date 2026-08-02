vim.opt.clipboard = "unnamedplus"
vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
-- vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.cursorline = true
vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', lead = '·'}
vim.opt.termguicolors = true
vim.opt.scrolloff = 8

-- Keybindings
vim.g.mapleader = " "

-- Toggle hlsearch if it's on, otherwise just do "enter"
vim.keymap.set("n", "<CR>", function()
	if vim.opt.hlsearch:get() then
		vim.cmd.nohl()
		return ""
	else
		return "<CR>"
	end
end, { expr = true })


-- Allow switching away from unsaved buffers without forcing a save
vim.opt.hidden = true

-- Open Explorer
-- vim.keymap.set('n', '<leader>e', ':Lexplore<CR>', { silent = true,  desc = 'Open/Close file explorer' })

-- Switch buffers using Shift + H/L (Left/Right)
vim.keymap.set('n', '<S-h>', ':bprevious<CR>', { silent = true, desc = 'Previous buffer' })
vim.keymap.set('n', '<S-l>', ':bnext<CR>', { silent = true, desc = 'Next buffer'})

-- Close the current buffer
vim.keymap.set('n', '<leader>q', ':bdelete<CR>', { silent = true, desc = 'Close buffer'})
vim.keymap.set('n', '<leader>Q', ':bdelete!<CR>', { silent = true, desc = 'Close buffer without saving'})

-- Split buffer
vim.keymap.set('n', '<leader>sv', ':vsplit<CR>', { silent = true, desc = 'Split vertical' })
vim.keymap.set('n', '<leader>sq', ':close<CR>', { silent = true, desc = 'Close split' })
vim.keymap.set('n', '<C-l>', '<C-w>l', { silent = true, desc = 'Focus right split' })
vim.keymap.set('n', '<C-h>', '<C-w>h', { silent = true, desc = 'Focus left split' })
vim.keymap.set('n', '<C-x>', '<C-w>x', { silent = true, desc = 'Swap window positions' })


