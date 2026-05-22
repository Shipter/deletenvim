return {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    config = function()
        require("nvim-treesitter").setup({
            sync_install = true,
            -- auto_install = true,
            -- ensure_installed = { "c", "lua", "vim", "vimdoc", "query", "javascript", "typescript", "html", "css", "python" }, -- Specify the languages you use
            require('nvim-treesitter').install({ "c", "lua", "vim", "vimdoc",
                "query", "javascript", "typescript", "html",
                "css", "python", "htmldjango", "bash"
            }):wait(300000),               -- Specify the languages you use
            highlight = {
                enable = true,             -- Enable Tree-sitter-based syntax highlighting
            },
            indent = {
                enable = true, -- Enable Tree-sitter-based indentation
            },
            -- You can also enable other modules like `incremental_selection` or `textobjects` here
        })
    end,
}
