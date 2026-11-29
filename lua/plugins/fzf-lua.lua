-- ================================================================================================
-- TITLE : fzf-lua
-- LINKS :
--   > github : https://github.com/ibhagwan/fzf-lua
-- ABOUT : lua-based fzf wrapper and integration.
-- ================================================================================================

return {
	"ibhagwan/fzf-lua",
	lazy = false,
	dependencies = {
		"nvim-tree/nvim-web-devicons",
		"folke/snacks.nvim",
	},
	keys = {
		{
			"<leader>ff",
			function()
				require("fzf-lua").files()
			end,
			desc = "Files",
		},
		{
			"<leader>fr",
			function()
				require("fzf-lua").oldfiles()
			end,
			desc = "Recent Files",
		},
		{
			"<leader>fp",
			"<cmd>AutoSession search<CR>",
			desc = "Sessions",
		},
		{
			"<leader>fR",
			function()
				require("fzf-lua").resume()
			end,
			desc = "Last Picker",
		},
		{
			"<leader>fa",
			function()
				require("fzf-lua").builtin()
			end,
			desc = "All Pickers",
		},
		{
			"<leader>fg",
			function()
				require("fzf-lua").live_grep()
			end,
			desc = "Live Grep",
		},
		{
			"<leader>b",
			function()
				require("fzf-lua").buffers()
			end,
			desc = "Buffers",
		},
		{
			"<leader>fh",
			function()
				require("fzf-lua").help_tags()
			end,
			desc = "Help Tags",
		},
		{
			"<leader>fn",
			function()
				require("mini.notify").show_history()
				require("fzf-lua").blines({
					prompt = "Notifications> ",
				})
			end,
			desc = "Notification History",
		},
		{
			"<leader>fx",
			function()
				require("fzf-lua").diagnostics_document()
			end,
			desc = "Diagnostics Document",
		},
		{
			"<leader>fX",
			function()
				require("fzf-lua").diagnostics_workspace()
			end,
			desc = "Diagnostics Workspace",
		},
		{
			"<leader>fs",
			function()
				require("fzf-lua").lsp_document_symbols()
			end,
			desc = "Document Symbols",
		},
		{
			"<leader>fS",
			function()
				require("fzf-lua").lsp_workspace_symbols()
			end,
			desc = "Workspace Symbols",
		},
	},

	opts = {
		winopts = {
			width = 0.55,
			height = 0.80,
			row = 0.5,
			col = 0.5,
			border = "rounded",
			backdrop = 60,
			preview = {
				layout = "vertical",
				vertical = "down:70%",
				border = "rounded",
				wrap = true,
			},
		},
		fzf_opts = {
			["--layout"] = "reverse",
			["--prompt"] = "> ",
		},
	},
}
