-- Neovim 0.10+ provides built-in commenting (gc / gcc / gc textobject).
-- Keep nvim-ts-context-commentstring for embedded languages (tsx, jsx, svelte, html).
return {
	"JoosepAlviste/nvim-ts-context-commentstring",
	event = { "BufReadPre", "BufNewFile" },
	opts = {
		enable_autocmd = false,
	},
	init = function()
		local get_option = vim.filetype.get_option
		vim.filetype.get_option = function(filetype, option)
			return option == "commentstring" and require("ts_context_commentstring.internal").calculate_commentstring()
				or get_option(filetype, option)
		end
	end,
}
