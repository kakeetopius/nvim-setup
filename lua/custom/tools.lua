-- Module for managing things like LSPs, DAPs, formatters.
local M = {}

---@class lsp
---@field name string
---@field enabled boolean
local lsp = {}
lsp.__index = lsp

---@param name string
---@param enabled boolean?
function lsp.new(name, enabled)
	local l = setmetatable({}, lsp)
	l.name = name
	if enabled == nil then enabled = true end
	l.enabled = enabled
	return l
end

local lsps = {
	lsp.new("ty"),
	lsp.new("clangd"),
	lsp.new("lua_ls"),
	lsp.new("gopls"),
	lsp.new("yamlls"),
	lsp.new("html"),
	lsp.new("cssls"),
	lsp.new("dockerls"),
	lsp.new("bashls"),
	lsp.new("powershell_es"),
	lsp.new("rust_analyzer", false), -- will be enabled by rustaceanvim
	lsp.new("docker_compose_language_service"),
	lsp.new("buf_ls"),
	lsp.new("solargraph"), -- a ruby lsp
	lsp.new("fish_lsp"),
}

---@type table<string, vim.lsp.Config>
M.lsp_configs = {
	---@type lspconfig.settings.clangd
	clangd = {
		cmd = {
			"clangd",
			"--background-index",
			"--clang-tidy",
			"--header-insertion=never",
			"--completion-style=detailed",
			"--cross-file-rename",
			"--all-scopes-completion",
			"--pch-storage=memory",
			"--function-arg-placeholders",
			"--query-driver=/usr/bin/gcc,/usr/bin/g++",
		},
		init_options = {
			clangdFileStatus = true,
			usePlaceholders = true,
			completeUnimported = true,
		},
	},
	gopls = {
		---@type lspconfig.settings.gopls
		settings = {
			gopls = {
				analyses = {
					unusedparams = true,
					shadow = true,
				},
				staticcheck = true,
				completeUnimported = true,
				usePlaceholders = true,
			},
		},
	},
	bashls = {
		filetypes = { "sh", "bash" },
		cmd = { "bash-language-server", "start" },
	},
}

function lsps:names()
	local lsp_names = {}
	for _, l in ipairs(self) do
		table.insert(lsp_names, l.name)
	end
	return lsp_names
end

function lsps:enabled()
	local lsp_names = {}
	for _, l in ipairs(self) do
		if not l.enabled then goto continue end
		table.insert(lsp_names, l.name)
		::continue::
	end
	return lsp_names
end

M.daps = {
	"debugpy",
	"delve",
	"codelldb",
	"rdbg",
}

M.formatters = {
	"ruff",
	"gofumpt",
	"prettier",
	"stylua",
}

M.formatters_by_ft = {
	javascript = { "prettier" },
	typescript = { "prettier" },
	javascriptreact = { "prettier" },
	typescriptreact = { "prettier" },
	css = { "prettier" },
	json = { "prettier" },
	lua = { "stylua" },
	python = { "ruff_format" },
	markdown = { "prettier" },
	go = { "gofumpt" },
	rust = { "rustfmt" },
}

---@type conform.FormatOpts
M.format_opts = {
	lsp_format = "fallback",
	async = false,
	timeout_ms = 2000,
}

-- names of all dev tools. To be used for installation purposes via MasonToolInstall
local function get_all_tools()
	local all_tools = {}
	vim.list_extend(all_tools, lsps:names())
	vim.list_extend(all_tools, M.daps)
	vim.list_extend(all_tools, M.formatters)
	return all_tools
end

M.enabled_lsps = lsps:enabled()
M.all_lsps = lsps:names()
M.all = get_all_tools()

return M
