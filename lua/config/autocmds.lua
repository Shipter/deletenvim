-- highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
	group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank({ timeout = 500 })
	end,
})

-- No auto comments on new line
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("no_auto_comment", {}),
	callback = function()
		vim.opt_local.formatoptions:remove({ "c", "r", "o" })
	end,
})

-- Set a fast timeout in Insert mode, and default in Normal mode
vim.api.nvim_create_autocmd({ "InsertEnter" }, {
	callback = function()
		vim.opt.timeoutlen = 30 -- Fast for Insert mode
	end,
})

vim.api.nvim_create_autocmd({ "InsertLeave" }, {
	callback = function()
		vim.opt.timeoutlen = 1000 -- Default for Normal mode
	end,
})

local group = vim.api.nvim_create_augroup("VisualTimeouts", { clear = true })
-- Match transition INTO any Visual Mode: v, V, or <C-v> (\x16)
vim.api.nvim_create_autocmd("ModeChanged", {
	group = group,
	pattern = "*:[vV\x16]*",
	callback = function()
		vim.opt.timeoutlen = 300 -- "fast" visual mode timeout
		print(vim.opt.timeoutlen)
	end,
})

-- Match transition OUT of any Visual Mode
vim.api.nvim_create_autocmd("ModeChanged", {
	group = group,
	pattern = "[vV\x16]*:*",
	callback = function()
		vim.opt.timeoutlen = 1000 -- Reset to global default
	end,
})
