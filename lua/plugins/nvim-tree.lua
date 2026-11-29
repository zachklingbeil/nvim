-- ================================================================================================
-- TITLE : nvim-tree.lua
-- ABOUT : A file explorer tree for Neovim, written in Lua.
-- LINKS :
--   > github : https://github.com/nvim-tree/nvim-tree.lua
-- ================================================================================================

return {
	"nvim-tree/nvim-tree.lua",
	lazy = false,
	config = function()
		-- Remove background color from the NvimTree window (ui fix)
		vim.cmd([[hi NvimTreeNormal guibg=NONE ctermbg=NONE]])

		require("nvim-tree").setup({
			filters = {
				dotfiles = false, -- Show hidden files (dotfiles)
			},
			view = {
				float = {
					enable = true,
					quit_on_focus_loss = true,
					open_win_config = function()
						local width = math.floor(vim.o.columns * 0.50)
						local height = math.floor(vim.o.lines * 0.50)
						return {
							relative = "editor",
							border = "rounded",
							width = width,
							height = height,
							row = math.floor((vim.o.lines - height) / 2),
							col = math.floor((vim.o.columns - width) / 2),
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
	end,
}
