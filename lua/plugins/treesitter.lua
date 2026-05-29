return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local status_configs, configs = pcall(require, "nvim-treesitter.configs")
		local status_install, install_config = pcall(require, "nvim-treesitter.install")
		if not (status_configs and status_install) then
			return
		end

		local dbox_shared = "distrobox enter -n treesitter-build -- "
		install_config.compilers = {
			dbox_shared .. "cc",
			dbox_shared .. "gcc"
		}
		install_config.prefer_git = false
		configs.setup({
			ensure_installed = { "bash", "lua", "markdown", "query" },
			highlight = {
				enable = true,
				additional_vim_regex_highlighting = false
			},
			indent = { enable = true }
		})
	end
}
