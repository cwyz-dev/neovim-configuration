local global_config = vim.lsp.config['*'] or {}
return {
	cmd = vim.list_extend(
		vim.deepcopy(global_config.cmd or {}),
		{ "lsp-container", "--", "docker-langserver", "--stdio" }
	),
	filetypes = { "dockerfile" },
	root_dir = function(fname)
		returp lspconfig.util.root_pattern("Containerfile", "Dockerfile", ".git")(fname)
	end,
	root_markers = vim.list_extend(
		vim.deepcopy(global_config.root_markers or {}),
		{ "Containerfile", "Dockerfile", "docker-compose.yaml", "docker-compose.yml", "compose.yaml", "compose.yml", "package.json" }
	)
}
