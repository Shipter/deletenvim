return {
	"nvim-telescope/telescope.nvim",
	version = "*",
	dependencies = {
		"nvim-lua/plenary.nvim",
		-- optional but recommended
		{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
	},

	config = function()
		require("telescope").setup({
			defaults = {
				mappings = {
					i = {
						["kj"] = "close",
						["jk"] = "close",
					},
					n = {
						["kj"] = "close",
						["jk"] = "close",
					},
				},
			},
		})

        local builtin = require("telescope.builtin")


		vim.keymap.set("n", "<leader>ff", function()
			builtin.find_files()
		end, { desc = "Telescope find files" })

		vim.keymap.set("n", "<leader>fa", function()
			builtin.find_files({ hidden = true })
		end, { desc = "Telescope find files including hidden" })

		vim.keymap.set("n", "<leader>fg", function()
			builtin.live_grep()
		end, { desc = "Telescope live grep" })

		vim.keymap.set("n", "<leader>fb", function()
			builtin.buffers()
		end, { desc = "Telescope buffers" })

		vim.keymap.set("n", "<leader>fn", function()
			builtin.find_files({
				cwd = vim.fn.stdpath("config"),
			})
		end, { desc = "Find files in Neovim config directory" })

		vim.keymap.set("n", "<leader>fp", function()
			builtin.find_files({
				cwd = vim.fn.expand("~/projects/"),
			})
		end, { desc = "Find files in Neovim '~/projects/' directory" })

		vim.keymap.set("n", "<leader>fc", function()
			builtin.find_files({
				cwd = vim.fn.expand("%:p:h"),
			})
		end, { desc = "Find files in current file's directory" })

		vim.keymap.set("n", "<leader>fh", function()
			builtin.help_tags()
		end, { desc = "Telescope help tags" })

		require("telescope").load_extension("fzf")
	end,
}
