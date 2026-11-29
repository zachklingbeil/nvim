-- ================================================================================================
-- TITLE : nvim-tree.lua
-- ABOUT : A file explorer tree for Neovim, written in Lua.
-- LINKS :
--   > github : https://github.com/nvim-tree/nvim-tree.lua
-- ================================================================================================

return {
	"nvim-tree/nvim-tree.lua",
	lazy = false,
	keys = {
		{
			"<leader>/",
			function()
				local file = vim.api.nvim_buf_get_name(0)
				local directory = vim.bo.buftype == "" and file ~= "" and vim.fs.dirname(file) or vim.fn.getcwd()
				require("nvim-tree.api").tree.toggle({
					path = directory,
					find_file = true,
				})
			end,
			desc = "Toggle File Explorer",
		},
	},
	config = function()
		-- Remove background color from the NvimTree window (ui fix)
		vim.cmd([[hi NvimTreeNormal guibg=NONE ctermbg=NONE]])

		require("nvim-tree").setup({
			filters = {
				dotfiles = false, -- Show hidden files (dotfiles)
			},
			view = {
				preserve_window_proportions = true,
				width = {
					min = 15,
					max = "80%",
					padding = 2,
				},
				float = {
					enable = true,
					quit_on_focus_loss = true,
					open_win_config = function()
						local lines = vim.o.lines - vim.o.cmdheight
						local width = math.max(1, math.min(20, vim.o.columns - 2))
						local height = math.max(1, math.min(20, lines - 2))
						return {
							relative = "editor",
							border = "rounded",
							width = width,
							height = height,
							row = math.max(0, math.floor((lines - height - 2) / 2)),
							col = math.max(0, math.floor((vim.o.columns - width - 2) / 2)),
						}
					end,
				},
			},
			actions = {
				open_file = {
					quit_on_open = true,
				},
			},
		})

		local api = require("nvim-tree.api")
		api.events.subscribe(api.events.Event.TreeRendered, function(data)
			if not data.winnr or not vim.api.nvim_win_is_valid(data.winnr) then
				return
			end

			local lines = vim.o.lines - vim.o.cmdheight
			local width = math.max(1, math.min(math.max(15, vim.api.nvim_win_get_width(data.winnr)), vim.o.columns - 2))
			local height = math.max(
				1,
				math.min(
					math.max(10, vim.api.nvim_buf_line_count(data.bufnr)),
					math.max(10, math.floor(lines * 0.80)),
					lines - 2
				)
			)
			vim.api.nvim_win_set_config(data.winnr, {
				relative = "editor",
				width = width,
				height = height,
				row = math.max(0, math.floor((lines - height - 2) / 2)),
				col = math.max(0, math.floor((vim.o.columns - width - 2) / 2)),
			})
		end)
	end,
}
