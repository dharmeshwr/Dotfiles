local gh = function(x)
	return "https://github.com/" .. x
end

vim.pack.add({
	-- UI
	{ src = gh("nvim-mini/mini.icons") },
	{ src = gh("nvim-mini/mini.statusline") },
	{ src = gh("b0o/incline.nvim") },
	{ src = gh("folke/snacks.nvim") },

	-- Editor
	{ src = gh("nvim-mini/mini.hipatterns") },
	{ src = gh("nvim-mini/mini.move") },
	{ src = gh("nvim-mini/mini.ai") },
	{ src = gh("nvim-mini/mini.pairs") },
	{ src = gh("windwp/nvim-ts-autotag") },
	{ src = gh("stevearc/oil.nvim") },
	{ src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
	{ src = gh("stevearc/conform.nvim") },
	{ src = gh("lewis6991/gitsigns.nvim") },
	{ src = gh("Aejkatappaja/cendre") },

	-- LSP
	{ src = gh("neovim/nvim-lspconfig") }, -- server configs used by vim.lsp.enable()
	{ src = gh("mason-org/mason.nvim") },
	{ src = gh("WhoIsSethDaniel/mason-tool-installer.nvim") },
	{ src = gh("saghen/blink.cmp"), version = vim.version.range("1.*") }, -- tagged release ships the prebuilt fuzzy matcher
})

-- Lazy: installed but kept off 'runtimepath'; the :CodeDiff stub :packadds it on first use.
vim.pack.add({
	{ src = gh("esmuellert/codediff.nvim") },
}, { load = function() end })

require("ninjafire.plugins.keymaps")
require("ninjafire.plugins.ui")
require("ninjafire.plugins.editor")
require("ninjafire.plugins.treesitter")
require("ninjafire.plugins.lsp")
require("ninjafire.plugins.format")
