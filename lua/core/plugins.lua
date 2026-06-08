local disabled_built_ins = {
	-- Archive utilities
	"gzip",
	"zip",
	"zipPlugin",
	"tar",
	"tarPlugin",

	-- Remote operations/File browsing
	"netrw",
	"netrwPlugin",
	"netrwSettings",
	"netrwFileHandlers",

	-- Automation / Asset packages
	"vimball",
	"vimballPlugin",
	"getscript",
	"getscriptPlugin",
	"rrhelper",

	-- UI / Text Editing / Formatting
	"2html_plugin",
	"logipat",
	--"spellfile_plugin",
	"matchit"
}
for _, plugin in ipairs(disabled_built_ins) do
	vim.g["loaded_" .. plugin] = 1
end

require("core.lazy")
