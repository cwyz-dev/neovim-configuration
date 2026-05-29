local global_config = vim.lsp.config['*'] or {}
return {
	cmd = vim.list_extend(
		vim.deepcopy(global_config.cmd or {}),
		{ "lsp-ini", "--", "taplo", "lsp", "run" }
	),
	filetypes = { "ini", "toml" }
}
