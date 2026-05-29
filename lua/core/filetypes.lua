vim.filetype.add({
	-- Exact filename match: Highest priority
	filename = {
		[ "Containerfile" ] = "dockerfile",
		[ "ansible.cfg" ] = "ini",
		[ ".ansible.cfg" ] = "ini"
	},

	-- Context pattern match: Mid priority
	pattern = {
		[ ".*/ansible%.cfg" ] = "ini"
	},

	-- Fallback extension match: Lovest priority
	extension = {
		yml = function(path, bufnr)
			if vim.fs.find(
				{ "roles", "playbooks" },
				{ path = path, upward = true }
			)[1] then
				return "yaml.ansible"
			end
			return "yaml"
		end,
		yaml = function(path, bufnr)
			if vim.fs.find(
				{ "roles", "playbooks" },
				{ path = path, upward = true }
			)[1] then
				return "yaml.ansible"
			end
			return "yaml"
		end,
		cfg = function(path, bufnr)
			-- CFGs that are just INIs
			local first_line = vim.api.nvim_buf_get_lines(bufnr, 0, 1, false)[1] or ""
			if first_line:match("^%s*%[.*%]") then
				return "ini"
			end
			-- CFGs that are just YAMLs

			-- Fallback to assume INI
			return "ini"
		end,
		[ "Containerfile" ] = "dockerfile"
	}
})
