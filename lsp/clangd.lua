return {
	cmd = {
    "clangd",
  "--background-index",
  "--clang-tidy",
  "--log=verbose",
  "--completion-style=detailed",
  "--header-insertion=iwyu",
  "offset-encoding=utf-16",

},
	filetypes = { "cpp", "c", "objc", "objcpp" },
	root_markers = { "main", "compile_commands.json", "compile_flags.txt", ".git"} ,
	init_options = {
		fallbackFlags = {
			"-std=c17",
			-- "-std=c++17",
		},
	},
}
