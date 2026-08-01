require("vim-options")

-- Install plugins
vim.pack.add({
    'https://github.com/nvim-treesitter/nvim-treesitter',
    'https://github.com/ellisonleao/gruvbox.nvim',
    'https://github.com/tpope/vim-surround'
})

-- Activate plugins
require("gruvbox").setup()
vim.cmd.colorscheme("gruvbox")

-- treesitter
require("nvim-treesitter").install { 'bash', 'c', 'c_sharp', 'cpp', 'css', 'csv', 'diff', 'dockerfile', 'go', 'html', 'hyprlang', 'ini', 'java', 'javascript', 'json', 'kotlin', 'lua', 'markdown', 'nginx', 'ocaml', 'odin', 'passwd', 'pascal', 'perl', 'php', 'powershell', 'python', 'regex', 'rust', 'sql', 'ssh_config', 'swift', 'toml', 'typescript', 'udev', 'vim', 'xml', 'yaml', 'zig', 'zsh' }
-- highlighting
vim.api.nvim_create_autocmd('FileType', {
    pattern = { '<filetype>' },
    callback = function() vim.treesitter.start() end,
})
-- folding
-- vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
-- vim.wo[0][0].foldmethod = 'expr'
vim.opt.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.opt.foldmethod = 'expr'
vim.opt.foldlevel = 99
-- indentation
vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

