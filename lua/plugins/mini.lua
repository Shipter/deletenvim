local opts = {
	noremap = true, -- non-recursive
	silent = true, -- do not show message
}
return {
	"nvim-mini/mini.nvim",
	version = "*",
	config = function()
		local mini_files_setup = -- No need to copy this inside `setup()`. Will be used automatically.
			{
				-- Customization of shown content
				content = {
					-- Predicate for which file system entries to show
					filter = nil,
					-- Highlight group to use for a file system entry
					highlight = nil,
					-- Prefix text and highlight to show to the left of file system entry
					prefix = nil,
					-- Order in which to show file system entries
					sort = nil,
				},

				-- Module mappings created only inside explorer.
				-- Use `''` (empty string) to not create one.
				mappings = {
					close = "q",
					go_in = "l",
					go_in_plus = "L",
					go_out = "h",
					go_out_plus = "H",
					mark_goto = "'",
					mark_set = "m",
					reset = "<BS>",
					reveal_cwd = "@",
					show_help = "g?",
					synchronize = "=",
					trim_left = "<",
					trim_right = ">",
				},

				-- General options
				options = {
					-- Whether to delete permanently or move into module-specific trash
					permanent_delete = true,
					-- Whether to use for editing directories
					use_as_default_explorer = true,
				},

				-- Customization of explorer windows
				windows = {
					-- Maximum number of windows to show side by side
					max_number = math.huge,
					-- Whether to show preview of file/directory under cursor
					preview = true,
					-- Width of focused window
					width_focus = 50,
					-- Width of non-focused window
					width_nofocus = 15,
					-- Width of preview window
					width_preview = 50,
				},
				-- vim.keymap.set("n", "<Leader>o", ":lua MiniFiles.open()<CR>", opts)
				vim.keymap.set("n", "<Leader>o", function()
					local MiniFiles = require("mini.files")
					-- Close if open, otherwise open
					local success = MiniFiles.close()
					if not success then
						MiniFiles.open(vim.fn.expand("%:p:h"))
						--Reveal the current working directory after opening
						vim.defer_fn(function()
							MiniFiles.reveal_cwd()
						end, 30)
					end
				end, { desc = "Toggle MiniFiles" }, opts),
			}
		require("mini.pairs").setup()
		require("mini.surround").setup()
		require("mini.ai").setup()
		require("mini.files").setup(mini_files_setup)
		require("mini.icons").setup()
		require("mini.notify").setup() -- Need for novice.nvim
	end,
}
