return {
	{
		"tpope/vim-fugitive",
		event = "VeryLazy",
	},
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			require("gitsigns").setup()

			-- NOTE: Both lines previously bound <leader>hp; only toggle_current_line_blame was active.
			-- Preserved effective behavior to avoid changing existing keybindings.
			vim.keymap.set("n", "<leader>hp", ":Gitsigns toggle_current_line_blame<CR>")
		end,
	},
}
