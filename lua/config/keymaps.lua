vim.g.mapleader = " "
local keys = vim.keymap
local noremap = { noremap = true, silent = true }
local remap = { remap = true, silent = true }

keys.set("n", "<esc>", "<cmd>noh<cr>", noremap)

-- Buffer
keys.set("n", "<leader>bd", "<cmd>bdelete<cr>", noremap)
keys.set("n", "b[", "<cmd>bprevious<cr>", noremap)
keys.set("n", "b]", "<cmd>bnext<cr>", noremap)

-- Diagnostics
-- keys.set("n", "<leader>dn", function()
-- vim.diagnostic.goto_next()
-- end)

-- Edit Code
keys.set("i", "jk", "<esc><cmd>silent! update<cr>", noremap)
keys.set("n", "s", '"_s', noremap)
keys.set("n", "x", '"_x', noremap)
-- keys.set("n", "<C-a>", "ggVG", { remap = true })

keys.set("n", "<C-/>", "<S-v>gc", remap)
keys.set("v", "<C-/>", "gc", remap)

keys.set("v", "<", "<gv", noremap)
keys.set("v", ">", ">gv", noremap)

-- Increment/Decrement
-- keys.set("n", "+", "<C-a>", noremap)
-- keys.set("n", "-", "<C-x>", noremap)

-- Cursor Move
keys.set("n", "gh", "0", { silent = true, desc = "Go to the start of the line" })
keys.set("n", "gs", "^", { silent = true, desc = "Go to first non-whitespace character of the line" })
keys.set("n", "gl", "$", { silent = true, desc = "Go to the end of the line" })

-- Terminal
keys.set("t", "<esc>", "<C-\\><C-n>", { silent = true, desc = "Escape insert mode" })

-- LSP
keys.set("n", "<C-k>", function() vim.diagnostic.open_float(nil, {focus=false}) end, noremap)
-- keys.set('n', 'K', vim.lsp.buf.hover, { desc = 'Show hover' })
keys.set('n', 'gd', vim.lsp.buf.definition, { desc = 'Go to definition' })
keys.set('n', 'gi', vim.lsp.buf.implementation, { desc = 'Go to implementation'})

-- Window
-- keys.set("n", "<C-h>", "<C-w>h", { silent = true, desc = "Go to left window", remap = true })
-- keys.set("n", "<C-j>", "<C-w>j", { silent = true, desc = "Go to lower window", remap = true })
-- keys.set("n", "<C-k>", "<C-w>k", { silent = true, desc = "Go to upper window", remap = true })
-- keys.set("n", "<C-l>", "<C-w>l", { silent = true, desc = "Go to right window", remap = true })

-- keys.set('n', '<C-Up>', '<cmd>resize +2<cr>', { desc = 'Increase window height' })
-- keys.set('n', '<C-Down>', '<cmd>resize -2<cr>', { desc = 'Decrease window height' })
-- keys.set('n', '<C-Right>', '<cmd>vertical resize +2<cr>', { desc = 'Increase window width' })
-- keys.set('n', '<C-Left>', '<cmd>vertical resize -2<cr>', { desc = 'Decrease window width' })

-- https://github.com/mhinz/vim-galore#saner-behavior-of-n-and-n
--[[
keys.set('n', 'n', ''Nn'[v:searchforward].'zv'', { expr = true, desc = 'Next search result' })
keys.set('x', 'n', ''Nn'[v:searchforward]', { expr = true, desc = 'Next search result' })
keys.set('o', 'n', ''Nn'[v:searchforward]', { expr = true, desc = 'Next search result' })
keys.set('n', 'N', ''nN'[v:searchforward].'zv'', { expr = true, desc = 'Prev search result' })
keys.set('x', 'N', ''nN'[v:searchforward]', { expr = true, desc = 'Prev search result' })
keys.set('o', 'N', ''nN'[v:searchforward]', { expr = true, desc = 'Prev search result' })
]]

-- lazy
keys.set("n", "<leader>L", "<cmd>Lazy<cr>", noremap)

if vim.g.vscode then
	local vs = require("vscode-neovim")

	keys.set("n", "b[", function()
	vs.call("workbench.action.previousEditor")
	end, { silent = true })
	keys.set("n", "b]", function()
	vs.call("workbench.action.nextEditor")
	end, { silent = true })

	keys.set("n", "<leader>e", function()
	vs.call("workbench.action.toggleSidebarVisibility")
	end, { silent = true })

	-- Resize view size
	keys.set('n', '<C-Up>', function() vs.call('workbench.action.increaseViewSize') end, { desc = 'Increase window height' })
	keys.set('n', '<C-Down>', function() vs.call('workbench.action.decreaseViewSize') end, { desc = 'Decrease window height' })
	keys.set('n', '<C-Right>', function() vs.call('workbench.action.increaseViewSize') end, { desc = 'Increase window width' })
	keys.set('n', '<C-Left>', function() vs.call('workbench.action.decreaseViewSize') end, { desc = 'Decrease window width' })
end
