require("config.options")
require("config.keybinds")

vim.pack.add({
    'https://github.com/nvim-tree/nvim-web-devicons',
    'https://github.com/nvim-lualine/lualine.nvim',
    'https://github.com/brenoprata10/nvim-highlight-colors',
    'https://github.com/morhetz/gruvbox',
    'https://github.com/nvim-treesitter/nvim-treesitter'
})

require("nvim-highlight-colors").setup({})
require("lualine").setup({
    options = {
        theme = 'gruvbox_dark' 
    }
})

vim.cmd("colorscheme gruvbox")
-- Clear background colors for transparency
local groups = {
  "Normal",
  "NormalNC",
  "SignColumn",
  "LineNr",
  "Folded",
  "NonText",
  "SpecialKey",
  "VertSplit",
  "EndOfBuffer",
  "NormalFloat",
}

for _, group in ipairs(groups) do
  vim.api.nvim_set_hl(0, group, { bg = "NONE", ctermbg = "NONE" })
end

require("config.treesitter")
