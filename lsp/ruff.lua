return {
	-- cmd = { "~/.local/share/nvim/mason/bin/ruff", "server" },
	cmd = { "ruff", "server" },
	filetypes = { "python" },
	root_markers = {
		"pyproject.toml",
		"setup.py",
		"setup.cfg",
		"requirements.txt",
		"Pipfile",
		"pyrightconfig.json",
		".git",
	},
	init_options = {
		settings = {
			-- Ruff language server settings go here
			fixAll = true,
			lint = {
				ignore = { "F403" },
			},
		},
	},
}
