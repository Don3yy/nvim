vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')


-- General navigation
vim.keymap.set('n', '<leader>e', '<cmd>NvimTreeToggle<CR>', { desc = 'Nvim Tree', silent = true })


-- Bufferline
vim.keymap.set('n', '<leader>bp', '<Cmd>BufferLinePick<CR>', { desc = 'Buffer pick', silent = true }) -- Pick and jump to a specific buffer
vim.keymap.set('n', '<leader>bc', '<Cmd>bdelete<CR>', { desc = 'Close buffer', silent = true }) -- Close buffer

vim.keymap.set('n', '<S-h>', '<cmd>:bnext<CR>', { desc = 'Buffer revious', silent = true })
vim.keymap.set('n', '<S-l>', '<cmd>:bnext<CR>', { desc = 'Buffer next', silent = true })

-- Split navigation
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })


-- Telescope
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
vim.keymap.set('n', '<leader>fc', function() builtin.find_files { cwd = vim.fn.stdpath 'config', follow = true } end, { desc = 'Telescope find config files' })
vim.keymap.set('n', '<leader>nh', '<cmd>Telescope notify<CR>', { desc = 'Telescope notifcation history' })


-- Quality of life
vim.keymap.set('v', '<', '<gv', { desc = "Unindent and keep selection" })
vim.keymap.set('v', '>', '>gv', { desc = "Indent and keep selection" })
vim.keymap.set('v', 'J', ":m '>+1<CR>gv=gv", { desc = 'Moves lines down in visual selector'})
vim.keymap.set('v', 'K', ":m '<-2<CR>gv=gv", { desc = 'Moves lines down in visual selector'})

-- Comments
vim.keymap.set('n', '<C-/>', 'gcc', { remap = true, desc = "Comment line" })
vim.keymap.set('x', '<C-/>', 'gc', { remap = true, desc = "Comment selection" })


-- LSP
-- Buffer-local mappings whenever an LSP attaches
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(event)
    local opts = { buffer = event.buf }

    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
    vim.keymap.set("n", "<leader>f", function()
      vim.lsp.buf.format()
    end, opts)
  end,
})

vim.keymap.set('n', 'gl', vim.diagnostic.open_float, { desc = 'Open diagnostic buffer' })
