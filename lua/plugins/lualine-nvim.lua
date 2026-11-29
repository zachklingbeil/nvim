-- ================================================================================================
-- TITLE : lualine.nvim
-- LINKS :
--   > github : https://github.com/nvim-lualine/lualine.nvim
-- ABOUT : A blazing fast and easy to configure Neovim statusline written in Lua.
-- ================================================================================================

return {
	"nvim-lualine/lualine.nvim",
	config = function()
		local theme = require("lualine.themes.tokyodark")

		require("lualine").setup({
			options = {
				theme = theme,
				section_separators = "",
				component_separators = "",
				always_divide_middle = false,
			},
			sections = {
				lualine_a = {},
				lualine_b = {},
				lualine_c = {
					"%=",
					"filename",
					{
						"mode",
						color = function()
							local mode = require("lualine.highlight").get_mode_suffix():sub(2)
							return { fg = (theme[mode] or theme.normal).a.bg, bg = theme.normal.c.bg, gui = "bold" }
						end,
					},
					"diff",
					"diagnostics",
					"%=",
				},
				lualine_x = {},
				lualine_y = {},
				lualine_z = {},
			},
			inactive_sections = {
				lualine_x = {},
			},
		})
	end,
}
