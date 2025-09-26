return {
    -- https://github.com/nvim-treesitter/nvim-treesitter
    {
        "nvim-treesitter/nvim-treesitter",
        branch = 'master',
        lazy = false,
        build = ":TSUpdate",
        opts = {
            auto_install = true,
            ensure_installed = {
                "bash",
                "javascript",
                "html",
                "markdown",
                "lua",
            },
            highlight = {
                enable = true
            },
            indent = {
                enable = true
            },
            sync_install = false,
        },
    },
    {
        "williamboman/mason.nvim",
        opts = {},
    },
    {
        'echasnovski/mini.completion',
        version = '*',
        dependencies = {
            {
                'echasnovski/mini.icons',
                version = '*',
                opts = {},
            },
            {
                'echasnovski/mini.snippets',
                version = '*',
                opts = {},
            },
        },
        opts = {},
    },
}
