return {{
	'neovim/nvim-lspconfig',
	dependencies = { 'saghen/blink.cmp' },
	config = function()
		require('config.lsp_handlers').setup()
		local servers = {
			--'pyright',
			--'ts_ls',
			--'html',
			'lua_ls'
		}
		for _, server in ipairs(servers) do
			vim.lsp.enable(server)
		end
	end
}}
