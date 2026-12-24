return {
	"williamboman/mason.nvim",
	dependencies = {
		"williamboman/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
	},
	config = function()
		require("mason").setup()

		require("mason-lspconfig").setup({
			automatic_installation = true,
			ensure_installed = {
				"lua_ls",
				"cssls",
				"gopls",
				"eslint",
				"somesass_ls",
				"emmet_ls",
				"clangd",
				"jsonls",
				"yamlls",
				"vtsls",
				"pyright",
				"tailwindcss",
				"rust_analyzer",
				"verible",
				"vhdl_ls",
			},
			-- Note: mason-workaround.lua pins mason.nvim v1.11.0 / mason-lspconfig v1.32.0
			-- (where automatic_enable is not used; LSP servers are enabled via vim.lsp.enable).
		})

		require("mason-tool-installer").setup({
			ensure_installed = {
				"prettier",
				"stylua",
				"eslint_d",
				"black",
				"isort",
				"goimports",
				"gofumpt",
				"clang-format",
				"vsg",
			},
		})
	end,
}
