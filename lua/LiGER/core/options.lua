vim.g.netrw_liststyle = 3

vim.opt.relativenumber = false
vim.opt.number = true

--tab and indentation
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.autoindent = true

-- Ensure .v files default to verilog instead of the V language
vim.g.filetype_v = "verilog"

vim.filetype.add({
	extension = {
		v = "verilog",
		vh = "verilog",
		sv = "systemverilog",
		svh = "systemverilog",
		vhd = "vhdl",
		vhdl = "vhdl",
	},
})

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("UserIndentSettings", { clear = true }),
	pattern = { "rust", "go", "c", "cpp", "py", "hpp" },
	callback = function()
		vim.bo.tabstop = 4
		vim.bo.shiftwidth = 4
		vim.bo.softtabstop = 4
		vim.bo.expandtab = true
	end,
})

vim.opt.wrap = false

vim.opt.showmode = false

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.cursorline = true

vim.opt.termguicolors = true
vim.opt.background = "dark"
vim.opt.signcolumn = "yes"

vim.opt.backspace = "indent,eol,start"

vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.scrolloff = 5
vim.opt.sidescrolloff = 5

vim.o.winborder = "rounded"
