require("vim-options")

-- Install plugins
vim.pack.add({
	'https://github.com/nvim-treesitter/nvim-treesitter',
	'https://github.com/ellisonleao/gruvbox.nvim',
	'https://github.com/nvim-mini/mini.nvim',
	'https://github.com/nvim-telescope/telescope.nvim',
	'https://github.com/nvim-lua/plenary.nvim',
	'https://github.com/nvim-tree/nvim-web-devicons',
	'https://github.com/neovim/nvim-lspconfig',
	'https://github.com/mason-org/mason.nvim',
	'https://github.com/mason-org/mason-lspconfig.nvim',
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
vim.opt.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.opt.foldmethod = 'expr'
vim.opt.foldlevel = 99
-- indentation
vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

-- mini tools
require("mini.surround").setup()
require("mini.indentscope").setup()
require("mini.statusline").setup()
require("mini.tabline").setup()
require("mini.icons").setup()
require("mini.completion").setup()
require("mini.pairs").setup()
require("mini.notify").setup()
require("mini-files") -- separate config
require("mini-clue") -- separate config
require("mini-map") -- separate config

-- telescope
require("telescope-config")

-- mason lsp server
require("mason").setup()
require("mason-lspconfig").setup {
    ensure_installed = { "lua_ls" },
}

