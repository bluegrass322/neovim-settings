return {
    {
        'echasnovski/mini.tabline',
        version = '*',
        opts = {
            show_icons = false,
        },
    },
    {
        "echasnovski/mini.statusline",
        version = '*',
        opts = {},
    },
    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        opts = {
            transparent = true,
        },
        config = function() 
            vim.cmd[[colorscheme tokyonight-night]]
        end
    },
    -- {
    --     'nvim-mini/mini.base16',
    --     version = '*',
    --     opts = {
    --         palette = {
    --             base00 = '#010515', -- background
    --             base01 = '#010515', -- window background
    --             base02 = '#c1e4ff', -- highlight
    --             base03 = '#10b6ff', -- comment, gutter
    --             base04 = '#10b6ff', --
    --             base05 = '#10b6ff',
    --             base06 = '#10b6ff',
    --             base07 = '#10b6ff',
    --             base08 = '#10b6ff',
    --             base09 = '#10b6ff',
    --             base0A = '#10b6ff',
    --             base0B = '#10b6ff',
    --             base0C = '#10b6ff', -- bracket
    --             base0D = '#10b6ff',
    --             base0E = '#10b6ff',
    --             base0F = '#10b6ff',
    --         },
    --         use_cterm = true,
    --     },
    -- },
    -- {
    --     "echasnovski/mini.clue",
    --     version = '*',
    --     opts = {},
    -- },
}
