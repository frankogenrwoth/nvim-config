return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main", -- Critical: 'master' is frozen and incompatible
	build = ":TSUpdate",
	lazy = false, -- Ensure it loads early
	-- Remove 'main = "nvim-treesitter.configs"' entirely
	opts = {
		ensure_installed = { "lua", "vim", "python", "javascript", "typescript", "latex", "bibtex" }, -- Add your languages
		highlight = {
			enable = true, -- Enable syntax highlighting
			additional_vim_regex_highlighting = false,
		},
		indent = {
			enable = true, -- Enable indentation
		},
	},

	config = function(_, opts)
		local ts = require("nvim-treesitter")
		ts.setup(opts)
	end,
}
