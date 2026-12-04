-- Formatting: oxfmt when the project has an .oxfmtrc, otherwise prettierd -> prettier
local web = { "oxfmt", "prettierd", "prettier", stop_after_first = true }

require("conform").setup({
	default_format_opts = {
		timeout_ms = 3000,
		lsp_format = "fallback", -- use the LSP formatter when no CLI formatter applies
	},
	formatters_by_ft = {
		javascript = web,
		typescript = web,
		javascriptreact = web,
		typescriptreact = web,
		json = web,
		css = web,
		scss = web,
		less = web,
		html = web,
		markdown = web,
		["markdown.mdx"] = web,
		yaml = web,
		lua = { "stylua" },
		sh = { "shfmt" },
	},
	formatters = {
		-- Only "available" when an .oxfmtrc.json(c) is found, so other projects fall through to prettier
		oxfmt = { require_cwd = true },
	},
	format_on_save = function(bufnr)
		if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
			return
		end
		return { timeout_ms = 2000, lsp_format = "fallback" }
	end,
})

-- Let `gq` use conform too
vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"

vim.keymap.set({ "n", "x" }, "<leader>cf", function()
	require("conform").format({ async = true })
end, { desc = "Format buffer/selection" })

-- :FormatToggle   -> toggle format-on-save globally
-- :FormatToggle!  -> toggle for the current buffer only
vim.api.nvim_create_user_command("FormatToggle", function(args)
	if args.bang then
		vim.b.disable_autoformat = not vim.b.disable_autoformat
		vim.notify("Format on save (buffer): " .. (vim.b.disable_autoformat and "off" or "on"))
	else
		vim.g.disable_autoformat = not vim.g.disable_autoformat
		vim.notify("Format on save: " .. (vim.g.disable_autoformat and "off" or "on"))
	end
end, { bang = true, desc = "Toggle format on save" })
