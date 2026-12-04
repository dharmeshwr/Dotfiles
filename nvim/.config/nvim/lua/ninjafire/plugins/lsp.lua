require("mason").setup()
require("mason-tool-installer").setup({
	ensure_installed = {
		"tree-sitter-cli",
		"lua-language-server",
		"prettier",
		"prettierd",
		"shellcheck",
		"shfmt",
		"stylua",
		"eslint-lsp",
		"oxlint",
		"oxfmt",
		"tailwindcss-language-server",
		"vtsls",
		"css-lsp", -- cssls
		"glsl_analyzer",
	},
	auto_update = false,
	run_on_start = true,
})

-- Completion kind icons from utils/icons (blink adds its own gap, so trim the padding)
local kind_icons = {}
for kind, icon in pairs(require("ninjafire.utils.icons").kinds) do
	kind_icons[kind] = vim.trim(icon)
end

-- Completion menu (LSP, path, snippets, buffer words)
---@module 'blink.cmp'
---@type blink.cmp.Config
require("blink.cmp").setup({
	keymap = { preset = "default" }, -- <C-y> accept, <C-n>/<C-p> navigate, <C-space> open
	appearance = { kind_icons = kind_icons },
	completion = {
		menu = {
			draw = {
				treesitter = { "lsp" }, -- syntax-highlight LSP item labels
			},
		},
		documentation = {
			auto_show = true,
			auto_show_delay_ms = 200,
		},
	},
	signature = { enabled = true },
	cmdline = {
		keymap = {
			preset = "cmdline",
			["<Right>"] = false, -- keep arrows for moving the cursor
			["<Left>"] = false,
		},
		completion = {
			list = { selection = { preselect = false } },
			menu = {
				-- auto-open only for ":" commands, not "/" searches
				auto_show = function()
					return vim.fn.getcmdtype() == ":"
				end,
			},
			ghost_text = { enabled = true },
		},
	},
})

local capabilities = {
	workspace = {
		fileOperations = {
			didRename = true,
			willRename = true,
		},
	},
}
vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(capabilities),
})

-- Per-server settings live in after/lsp/<name>.lua

-- Toggle inlay hints (types/params shown inline)
vim.keymap.set("n", "<leader>ih", function()
	vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "Toggle inlay hints" })

vim.lsp.enable({
	"eslint",
	"oxlint",
	"lua_ls",
	"cssls",
	"vtsls",
	"tailwindcss",
	"glsl_analyzer",
})
