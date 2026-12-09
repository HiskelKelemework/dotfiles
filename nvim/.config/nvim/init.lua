-- Neovim configuration optimized for QWERTY keyboard
-- File: ~/.config/nvim/init.lua
-- Set leader key to space for QWERTY-friendly access
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
-- vim.opt.cmdheight = 0 -- remove gap below nvim status bar
vim.o.sessionoptions = 'blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions'

-- save undo history to file
vim.opt.undofile = true
vim.opt.undodir = vim.fn.stdpath 'state' .. '/undo'

-- Basic settings for performance and usability
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.number = true -- Show line numbers
vim.opt.relativenumber = true -- Relative line numbers
vim.opt.tabstop = 2 -- 2 spaces for tabs
vim.opt.shiftwidth = 2 -- 2 spaces for indent
vim.opt.expandtab = true -- Use spaces instead of tabs
vim.opt.smartindent = true -- Smart indentation
vim.opt.wrap = false -- Disable line wrap
vim.opt.termguicolors = true -- Enable 24-bit RGB colors
vim.opt.cursorline = true -- Highlight current line
vim.opt.scrolloff = 8 -- Keep 8 lines above/below cursor
vim.opt.splitright = true -- Open vertical splits to the right

-- yank to vim register by default
-- vim.opt.clipboard = 'unnamed' -- Sync with system clipboard

-- set ripgrep to be the default grep
vim.o.grepprg = 'rg --vimgrep --smart-case'
vim.o.grepformat = '%f:%l:%c:%m'

-- You might need to set other highlight groups to NONE as well for full transparency
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Diagnostic Config
-- See :help vim.diagnostic.Opts
vim.diagnostic.config {
  severity_sort = true,
  float = { border = 'rounded', source = 'if_many' },
  underline = { severity = vim.diagnostic.severity.ERROR },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = '󰅚 ',
      [vim.diagnostic.severity.WARN] = '󰀪 ',
      [vim.diagnostic.severity.INFO] = '󰋽 ',
      [vim.diagnostic.severity.HINT] = '󰌶 ',
    },
  },
  virtual_text = {
    source = 'if_many',
    spacing = 2,
  },
}

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system {
    'git',
    'clone',
    '--filter=blob:none',
    'https://github.com/folke/lazy.nvim.git',
    '--branch=stable',
    lazypath,
  }
end
vim.opt.rtp:prepend(lazypath)

-- Load plugins
require('lazy').setup 'plugins'

-- Treesitter folds (nvim 0.12+; nvim_treesitter#foldexpr is legacy)
vim.opt.foldmethod = 'expr'
vim.opt.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.opt.foldenable = true
vim.opt.foldlevelstart = 99

require 'remap'

-- THEME and TRANSPARENCY SETTINGS
vim.cmd 'colorscheme catppuccin'

--------------------------------------------  LSP -----------------------------------------------------
vim.lsp.config('*', { capabilities = require('cmp_nvim_lsp').default_capabilities() })

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('lsp-keymaps', { clear = true }),
  callback = function(ev)
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = ev.buf, desc = 'LSP: [G]oto [D]efinition' })
  end,
})

vim.lsp.enable 'lua_ls'
vim.lsp.enable 'vtsls'
vim.lsp.enable 'rust_ls'
vim.lsp.enable 'elixir_ls'
vim.lsp.enable 'ols'
vim.lsp.enable 'ocaml_ls'
