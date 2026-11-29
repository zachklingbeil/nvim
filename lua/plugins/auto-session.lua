return {
	"rmagatti/auto-session",
	lazy = false,
	dependencies = { "ibhagwan/fzf-lua" },
	keys = {
		{ "<leader>qs", "<cmd>AutoSession save<CR>", desc = "Save Session" },
		{ "<leader>qr", "<cmd>AutoSession restore<CR>", desc = "Restore Session" },
		{ "<leader>qd", "<cmd>AutoSession disable<CR>", desc = "Disable Session Autosave" },
	},
	opts = {
		suppressed_dirs = { "~/", "~/Downloads", "/" },
		session_lens = {
			picker = "fzf",
		},
	},
}
