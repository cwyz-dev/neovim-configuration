local M = {}
-- Global Defaults
M.root_markers = { ".git" }
M.cmd = { "distrobox", "enter", "-n" }
M.capabilities = vim.lsp.protocol.make_client_capabilities()
M.on_attach = function(client, bufnr)
	local opts = { buffer = bufnr, silent = true }
	vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
	vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
end

function M.setup()
	local lsp_dir = vim.fn.stdpath("config") .. "/lua/lsp"
	local lsp_servers = {}
	if vim.fn.isdirectory(lsp_dir) == 1 then
		for _,file in ipairs(vim.fn.readdir(lsp_dir)) do
			if file:match("%.lua$") and file ~= "init.lua" then
				local server_name = file:gsub("%.lua$", "")
				table.insert(lsp_servers, server_name)
			end
		end
	end
	vim.lsp.enable(lsp_servers)
end

return M

