-- ===  Essentials === 
vim.loader.enable()

vim.o.number = true
vim.o.relativenumber = true

vim.o.mouse = 'a'
vim.o.showmode = false
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)

vim.o.undofile = false

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.signcolumn = 'yes'
vim.o.cursorline = true
vim.opt.inccommand = 'split'

vim.o.updatetime = 250
vim.timeoutlen = 300

vim.o.splitright = true
vim.o.splitbelow = true

vim.o.list = true -- Sets how neovim will display certain whitespace characters in the editor.
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

vim.o.scrolloff = 10
vim.o.confirm = true

vim.o.breakindent = true
vim.o.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.autoindent = true

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = vim.fn.stdpath('data') .. "/undodir"
vim.opt.undofile = true

vim.opt.wrap = false

vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking (copying) text',
    group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
    callback = function() vim.hl.on_yank() end,
})

-- === LSP === 
-- === Nvim tree ===
-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- optionally enable 24-bit colour
vim.opt.termguicolors = true

-- empty setup using defaults
require("nvim-tree").setup()

-- OR setup with a config

---@type nvim_tree.config
--local config = {
--sort = {
  --sorter = "case_sensitive",
--},
--view = {
  --width = 30,
--},
--renderer = {
  --group_empty = true,
--},
--filters = {
  --dotfiles = true,
--},
--}
--require("nvim-tree").setup(config)


-- === Oil.nvim ===
local cofig = {
    view_options = {
        show_hidden = true
    }
}
require("oil").setup()

