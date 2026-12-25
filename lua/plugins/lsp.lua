return {
 {
	"https://github.com/nvim-treesitter/nvim-treesitter",
	branch = 'main',
	commit = "4916d65",
	lazy = false,
	build = ":TSUpdate",
	opts = {
		auto_install = true,
		ensure_installed = {
		"bash",
		"javascript",
		"html",
		"lua",
		"markdown",
		"typescript",
		},
		highlight = {
		enable = true
		},
		indent = {
		enable = true
		},
		sync_install = false,
	},
	config = function()
		vim.api.nvim_create_autocmd("FileType", {
		group = vim.api.nvim_create_augroup("vim-treesitter-start", {}),
		callback = function()
			pcall(vim.treesitter.start)
		end,
		})
	end,
	},
	{
	"mason-org/mason-lspconfig.nvim",
		dependencies = {
			{
				"mason-org/mason.nvim",
				opts = {
					automatic_installation = true,
					ensure_installed = {
						'lua_ls',
						'ts_ls',
						'stylua',
					}
				},
			},
			{
				"neovim/nvim-lspconfig",
				event = { "bufreadpre", "bufnewfile" },
			},
		},
		opts = {},
		config = true,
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
