return {
    {
        'echasnovski/mini.files',
        version = '*',
        opts = {},
        keys = {
            {
                "<leader>fe",
                function()
                    require("mini.files").open(vim.api.nvim_buf_get_name(0), true)
                end,
                desc = "Open Filer",
            },
        },
    },
	{
      "akinsho/toggleterm.nvim",
      version = "*",
      opts = {
          direction = 'float',
          insert_mappings = false,
          open_mapping = [[<leader>tt]],
          start_in_insert = true,
      },
	},
}
