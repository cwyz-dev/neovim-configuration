local M = {}

M.setup = function()
	vim.diagnostic.config({ float = { border = 'single' } })
	local orig_util_open_floating_preview = vim.lsp.util.open_floating_preview
	function vim.lsp.util.open_floating_preview(contents, sytax, opts, ...)
		opts = opts or {}
		opts.border = opts.border or 'single'
		return orig_util_open_floating_preview(contents, syntax, opts, ...)
	end
end

M.on_attach = function(client, bufnr)
	local opts = { buffer = bufnr, silent = true }
	vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
end

return M
