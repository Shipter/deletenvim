local opts = {
	noremap = true, -- non-recursive
	silent = true, -- do not show message
}

vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", opts)

-- Map jk and kj to <esc> in i, o, v mods
vim.keymap.set("i", "jk", "<esc>", opts)
vim.keymap.set("o", "jk", "<esc>", opts)
vim.keymap.set("v", "jk", "<esc>", opts)
vim.keymap.set("i", "kj", "<esc>", opts)
vim.keymap.set("o", "kj", "<esc>", opts)
vim.keymap.set("v", "kj", "<esc>", opts)

-- Save with <C-s>
-- vim.keymap.set('i', '<C-s>', ':wa<CR>', opts)
-- vim.keymap.set('n', '<C-s>', ':wa<CR>', opts)

-- Tab and Shift+Tab to indent
-- vim.keymap.set('n', '<Tab>', '>>', opts)
-- vim.keymap.set('n', '<S-Tab>', '<<', opts)
-- vim.keymap.set('v', '<Tab>', '><Esc>gv', opts)
-- vim.keymap.set('v', '<S-Tab>', '<<Esc>gv', opts)

-- Change a keyword under cursor, then press '.' to repeat
vim.keymap.set("n", "cn", "*``cgn", opts) -- Forword
vim.keymap.set("n", "cN", "*``cgN", opts) -- Backword

-- Copy/Paste To/from clipboard
vim.keymap.set("n", "<Leader>y", '"+yy', opts)
vim.keymap.set("n", "<Leader>Y", '"+y$', opts)
vim.keymap.set("v", "<Leader>y", '"+y', opts)
vim.keymap.set("n", "<Leader>p", '"+p', opts)

-- Save file
vim.keymap.set("n", "<Leader>w", ":w<CR>", opts)

-- Insert a line
vim.keymap.set("n", "<S-CR>", "o<Esc>", opts)
vim.keymap.set("i", "<S-CR>", "<Esc>o", opts)
-- Remove highlights
vim.keymap.set("n", "<Leader>n", ":nohl<CR>", opts)

-- Goto the last buffer
vim.keymap.set("n", "<Leader><Leader>", ":b#<CR>", opts)
-- List all buffers with 'gb' and accept a new buffer argument
vim.keymap.set("n", "gb", ":ls<CR>:b", opts)
-- Move to the previous buffer with 'gp'
vim.keymap.set("n", "gp", ":bp<CR>", opts)
-- Move to the next buffer with 'gn'
vim.keymap.set("n", "gn", ":bn<CR>", opts)

-- Better window navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", opts)
vim.keymap.set("n", "<C-j>", "<C-w>j", opts)
vim.keymap.set("n", "<C-k>", "<C-w>k", opts)
vim.keymap.set("n", "<C-l>", "<C-w>l", opts)

-- Resize with arrows
-- delta: 2 lines
vim.keymap.set("n", "<C-Up>", ":resize -2<CR>", opts)
vim.keymap.set("n", "<C-Down>", ":resize +2<CR>", opts)
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", opts)
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", opts)

vim.keymap.set("n", "<Leader>ls", ":checkhealth lsp<CR>", opts)

-- Diagnostic
vim.keymap.set("n", "<Leader>d", ":vim.diagnostic.open_float()<CR>")
