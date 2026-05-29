vim.lsp.config('*', {
	root_markers = { ".git" },
	on_attach = function(client, bufnr)
		local opts = { buffer = bufnr }
		vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
		vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
	end,
	cmd = { "distrobox", "enter", "-n" },
	capabilities = vim.lsp.protocol.make_client_capabilities()
})

local lsp_dir = vim.fn.stdpath("config") .. "/lsp"
local lsp_servers = {}

if vim.fn.isdirectory(lsp_dir) == 1 then
	for _, file in ipairs(vim.fn.readdir(lsp_dir)) do
		if file:match("%.lua$") then
			local server_name = file:gsub("%.lua$", "")
			table.insert(lsp_servers, server_name)
		end
	end
end

vim.lsp.enable(lsp_servers)
