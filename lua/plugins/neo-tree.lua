return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons",
		"MunifTanjim/nui.nvim",
	},
	-- Must be false so neo-tree intercepts `nvim .` when opening a directory
	lazy = false,

	-- 1. GLOBAL KEYMAPS (to open/toggle Neo-tree from anywhere)
	keys = {
		{ "<C-n>", "<cmd>Neotree focus<cr>", desc = "Focus Neo-tree" },
		{ "<leader>\\", "<cmd>Neotree toggle<cr>", desc = "Toggle Neo-tree" },
	},

	-- 2. PLUGIN SETTINGS & INTERNAL KEYMAPS
	opts = {
		filesystem = {
			-- "open_default" opens neo-tree in a sidebar when running `nvim .`
			-- Use "open_current" if you want it to take over the full window like netrw
			hijack_netrw_behavior = "open_default",

			-- Keymaps specific to the filesystem view
			window = {
				mappings = {
					["."] = "toggle_hidden",
					["/"] = "fuzzy_finder",
				},
			},
		},

		-- General keymaps active inside ANY Neo-tree window (filesystem, buffers, git)
		window = {
			position = "left",
			width = 30,
			mappings = {
				["<space>"] = "none", -- Useful if <space> is your leader key
				["l"] = "open",
				["h"] = "close_node",
				["q"] = "close_window",
				["R"] = "refresh",
			},
		},
	},
}
