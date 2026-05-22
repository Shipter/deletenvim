return {
	-- cmd = { "~/.local/share/nvim/mason/bin/ruff", "server" },
	cmd = { "ty", "server" },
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
	settings = {
		-- ty language server settings go here
		ty = {
			configuration = {
				rules = {

					["unresolved-attribute"] = "ignore",
				},
			},
		},
	},
}
