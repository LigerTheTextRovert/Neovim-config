-- Utility: run current file based on extension
local function run_current_file()
	local file = vim.fn.expand("%:p")
	local qfile = vim.fn.shellescape(file)
	local ext = vim.fn.expand("%:e")
	local cmd = nil

	if ext == "js" then
		cmd = "node " .. qfile
	elseif ext == "ts" then
		cmd = "tsx " .. qfile
	elseif ext == "py" then
		cmd = "python3 " .. qfile
	elseif ext == "java" then
		local class_name = vim.fn.shellescape(vim.fn.expand("%:t:r"))
		local dir = vim.fn.shellescape(vim.fn.expand("%:p:h"))
		cmd = string.format("cd %s && javac %s && java %s", dir, qfile, class_name)
	elseif ext == "cpp" then
		local output = vim.fn.shellescape(vim.fn.expand("%:r"))
		cmd = string.format("g++ %s -o %s && %s", qfile, output, output)
	elseif ext == "c" then
		local output = vim.fn.shellescape(vim.fn.expand("%:r"))
		cmd = string.format("gcc %s -o %s && %s", qfile, output, output)
	elseif ext == "v" or ext == "sv" then
		local output = vim.fn.shellescape(vim.fn.expand("%:r") .. ".vvp")
		cmd = string.format("iverilog -g2012 %s -o %s && vvp %s", qfile, output, output)
	elseif ext == "vhd" or ext == "vhdl" then
		if vim.fn.executable("ghdl") == 1 then
			local entity_name = vim.fn.shellescape(vim.fn.expand("%:t:r"))
			cmd = string.format("ghdl -a %s && ghdl -r %s", qfile, entity_name)
		elseif vim.fn.executable("nvc") == 1 then
			cmd = string.format("nvc -a %s", qfile)
		else
			print("No VHDL simulator found (install ghdl or nvc to run simulations)")
			return
		end
	else
		print("Unsupported file type: " .. ext)
		return
	end

	-- Open a split terminal and run
	vim.cmd("vsplit | terminal " .. cmd)
	vim.cmd("startinsert")
end

-- Keybinding
vim.keymap.set("n", "<leader>0", run_current_file, { noremap = true, silent = true })
