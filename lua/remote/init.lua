--General Remap
---------------

require('vim._core.ui2').enable({})
require('rick.utils.macro-autocmd')

vim.g.mapleader = " "

vim.o.signcolumn = 'yes'

vim.o.nu = true
vim.o.relativenumber = true

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.scrolloff = 8
vim.o.expandtab = true
vim.o.cmdheight = 0

vim.o.hlsearch = true
vim.o.incsearch = true

vim.g.dotnet_errors_only = true
vim.g.dotnet_show_project_file = false
vim.o.spelllang = 'en_us'

-- Enable diagnostic messages
vim.diagnostic.config({
    virtual_text = true,
    signs = true,
    underline = true,
    update_in_insert = false,
    severity_sort = true
})

--Window Navigation
vim.keymap.set('n', '<leader>j', '<C-w>j')
vim.keymap.set('n', '<leader>k', '<C-w>k')
vim.keymap.set('n', '<leader>h', '<C-w>h')
vim.keymap.set('n', '<leader>l', '<C-w>l')

function NMap(shortcut, func, desc)
    vim.keymap.set('n', shortcut, func, { desc = desc} )
end

NMap('ch', function() vim.cmd(':noh') end, 'Clear Highlight')
NMap('<leader>e', function() vim.cmd(":Ex") end, 'Activate NetRw file explorer')
NMap('<leader>w', function() vim.cmd(":w") end, '[W]rite')
NMap('<leader>q', function() vim.cmd(":q") end, '[Q]uit')
NMap('<leader>fq', function() vim.cmd(":q!") end, 'Force Quit a single file')
NMap('<leader>FQ', function() vim.cmd(":qall!") end, 'Force Quit')
NMap('tn', function() vim.cmd(":tabn") end, '[T]ab [N]ext')
NMap('tp', function() vim.cmd(":tabp") end, '[Tab [P]revious')
NMap('co', function() vim.cmd(":copen") end, 'QuickFix Open')
NMap('cl', function() vim.cmd(":cclose") end, 'QuickFix Close')
