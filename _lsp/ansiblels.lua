local global_config = vim.lsp.config['*'] or {}
return {
	root_markers = vim.list_extend(
		vim.deepcopy(global_config.root_markers or {}),
		{ "ansible.cfg", "requirements.yaml", "requirements.yml", "roles", "playbooks" }
	),
	cmd = vim.list_extend(
		vim.deepcopy(global_config.root_markers or {}),
		{ "lsp-ansible", "--", "ansible-language-server", "--stdio" }
	),
	filetiypes = { "yaml.ansible" },
	settings = {
		ansible = {
			ansible = { path = "ansible" },
			ansibleLint = {
				enabled = true,
				path = "ansible-lint"
			}
		}
	}
}
