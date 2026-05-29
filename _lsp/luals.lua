local global_config = vim.lsp.config['*'] or {}
return {
	cmd = vim.list_extend(
		vim.deepcopy(global_config.cmd or {}),
		{ "lsp-lua", "--", "lua-language-server" }
	),
	filetypes = { "lua" },
	root_markers = vim.list_extend(
		vim.deepcopy(global_config.root_markers or {}),
		{ ".luarc.json", ".luarc.jsonc" }
	),
	settings = {
		Lua = {
			runtime = { version = 'LuaJIT' },
			diagnostics = { globals = { 'vim' } },
			signatureHelp = { enabled = true },
			telemetry = { enable = false },
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
				checkThirdParty = false
			}
		}
	}
}
