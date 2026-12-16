-- Leader key (Space)
vim.g.mapleader = " "

-- PEP 8 indentation for Python (4 spaces)
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- Appearance and usability
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.termguicolors = true
vim.cmd.colorscheme("catppuccin")

-- Clipboard
vim.opt.clipboard = "unnamedplus"

-- Set up UI plugins
require('lualine').setup()
require('nvim-tree').setup()
require('gitsigns').setup()

-- Treesitter (syntax highlighting)
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'python', 'nix', 'lua', 'sh', 'bash', 'json', 'markdown' },
  callback = function()
    vim.treesitter.start()
  end,
})

-- Completion (nvim-cmp)
local cmp = require('cmp')
cmp.setup({
  mapping = cmp.mapping.preset.insert({
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
    ['<Tab>'] = cmp.mapping.select_next_item(),
    ['<S-Tab>'] = cmp.mapping.select_prev_item(),
  }),
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
  }),
})

-- Python LSP (Pyright + Ruff)
local capabilities = require('cmp_nvim_lsp').default_capabilities()
vim.lsp.config('*', {
  capabilities = capabilities,
})
vim.lsp.enable({ 'pyright', 'ruff' })

-- Tidal
vim.g.tidal_ghci = "ghci"
vim.g.tidal_target = "terminal"

-- Essential keymaps
local map = vim.keymap.set
map('n', '<leader>e', ':NvimTreeToggle<CR>', { desc = 'Toggle file explorer' })
map('n', '<leader>ff', ':Telescope find_files<CR>', { desc = 'Find files' })
map('n', '<leader>fg', ':Telescope live_grep<CR>', { desc = 'Live grep' })
map('n', 'gd', vim.lsp.buf.definition, { desc = 'Go to definition' })
map('n', 'K', vim.lsp.buf.hover, { desc = 'Hover documentation' })
