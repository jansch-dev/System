require("mini.files").setup()
vim.keymap.set('n', '<Leader>e', MiniFiles.open, { silent = true, desc = 'Open Explorer' })
