return {
	{
	'echasnovski/mini.tabline',
	version = '*',
	opts = {
		show_icons = false,
	},
	config = true,
	},
	{
	"folke/noice.nvim",
	event = "VeryLazy",
	dependencies = {
		-- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
		"MunifTanjim/nui.nvim",
		-- OPTIONAL:
		-- --	 `nvim-notify` is only needed, if you want to use the notification view.
		--	 If not available, we use `mini` as the fallback
		"rcarriga/nvim-notify",
	},
	opts = {
		lsp = {
		-- override markdown rendering so that **cmp** and other plugins use **Treesitter**
		override = {
		["vim.lsp.util.convert_input_to_markdown_lines"] = true,
		["vim.lsp.util.stylize_markdown"] = true,
		["cmp.entry.get_documentation"] = true, -- requires hrsh7th/nvim-cmp
		},
		},
		-- you can enable a preset for easier configuration
		presets = {
		bottom_search = true, -- use a classic bottom cmdline for search
		command_palette = true, -- position the cmdline and popupmenu together
		long_message_to_split = true, -- long messages will be sent to a split
		inc_rename = false, -- enables an input dialog for inc-rename.nvim
		lsp_doc_border = false, -- add a border to hover docs and signature help
		},
	},
	},
	{
	"RRethy/base16-nvim",
	lazy = false,
	priority = 1100,
	config = function()
		require('base16-colorscheme').setup({
		base00 = '#04141A',
		base01 = '#021C20',
		base02 = '#086776',
		base03 = '#07545F',
		base04 = '#0A7D8F',
		base05 = '#0FA3BD',
		base06 = '#0DA7BF',
		base07 = '#F5F0E8',
		base08 = '#EF4444',
		base09 = '#0FBCD7',
		base0A = '#10C9E5',
		base0B = '#0C92A7',
		base0C = '#0B8699',
		base0D = '#0EAFC8',
		base0E = '#0D9FB5',
		base0F = '#053F48',
		})
	end,
	},
}
