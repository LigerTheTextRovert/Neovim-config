return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local conform = require("conform")

		conform.setup({
			formatters_by_ft = {
				javascript = { "prettier", "biome" },
				typescript = { "prettier", "biome" },
				javascriptreact = { "prettier", "biome" },
				typescriptreact = { "prettier", "biome" },
				svelte = { "prettier" },
				css = { "prettier" },
				html = { "prettier" },
				go = { "goimports", "gofmt" },
				cpp = { "clang-format" },
				c = { "clang-format" },
				json = { "prettier" },
				markdown = { "prettier" },
				graphql = { "prettier" },
				lua = { "stylua" },
				python = { "isort", "black" },
				verilog = { "verible" },
				systemverilog = { "verible" },
				vhdl = { "vsg" },
			},
			formatters = {
				prettier = {
					prepend_args = { "--single-quote", "--jsx-single-quote" },
				},
				["clang-format"] = {
					prepend_args = function(_, ctx)
						if
							vim.fs.find({ ".clang-format", "_clang-format" }, { path = ctx.dirname, upward = true })[1]
						then
							return {}
						end
						return { "--style={BasedOnStyle: LLVM, IndentWidth: 4, TabWidth: 4}" }
					end,
				},
			},
			format_on_save = {
				lsp_format = "fallback",
				async = false,
				timeout_ms = 1000,
			},
		})

		vim.keymap.set({ "n", "v" }, "<leader>mp", function()
			conform.format({
				lsp_format = "fallback",
				async = false,
				timeout_ms = 1000,
			})
		end, { desc = "Format file or range (in visual mode)" })
	end,
}
