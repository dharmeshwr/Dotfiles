require("mini.ai").setup()

require("mini.pairs").setup({
	modes = { insert = true, command = true, terminal = false },
})

require("gitsigns").setup({
	current_line_blame = false, -- off for speed; <leader>gB toggles it, <leader>gb shows a popup
	on_attach = function(bufnr)
		local gs = require("gitsigns")
		local function map(lhs, rhs, desc)
			vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
		end

		map("]h", function()
			gs.nav_hunk("next")
		end, "Next git hunk")
		map("[h", function()
			gs.nav_hunk("prev")
		end, "Prev git hunk")
		map("<leader>gb", function()
			gs.blame_line({ full = true })
		end, "Blame line (popup)")
		map("<leader>gB", gs.toggle_current_line_blame, "Toggle inline blame")
		map("<leader>gp", gs.preview_hunk, "Preview hunk")
		map("<leader>gr", gs.reset_hunk, "Reset hunk")
		map("<leader>gs", gs.stage_hunk, "Stage hunk")
	end,
})

vim.api.nvim_create_user_command("CodeDiff", function(opts)
	vim.cmd.packadd("codediff.nvim")
	vim.cmd({
		cmd = "CodeDiff",
		args = opts.fargs,
		bang = opts.bang,
		range = opts.range > 0 and { opts.line1, opts.line2 } or nil,
	})
end, { nargs = "*", bang = true, range = true, desc = "CodeDiff (loads the plugin)" })
vim.keymap.set("n", "<leader>gd", "<cmd>CodeDiff<CR>", { desc = "CodeDiff (repo changes)" })

require("mini.move").setup()

local oil_detail = false
local oil_no_preview_ext = {
	png = true,
	jpg = true,
	jpeg = true,
	gif = true,
	webp = true,
	ico = true,
	bmp = true,
	pdf = true,
	zip = true,
	gz = true,
	tar = true,
	tgz = true,
	xz = true,
	["7z"] = true,
	rar = true,
	dmg = true,
	iso = true,
	mp3 = true,
	mp4 = true,
	mov = true,
	mkv = true,
	wav = true,
	flac = true,
	ttf = true,
	otf = true,
	woff = true,
	woff2 = true,
	exe = true,
	dll = true,
	so = true,
	dylib = true,
	o = true,
	a = true,
	class = true,
	jar = true,
	wasm = true,
	sqlite = true,
	db = true,
}
require("oil").setup({
	default_file_explorer = true,
	skip_confirm_for_simple_edits = true,
	columns = { "icon" },
	keymaps = {
		["h"] = { "actions.parent", mode = "n" },
		["q"] = { "actions.close", mode = "n" },
		["gd"] = {
			desc = "Toggle file size column",
			callback = function()
				oil_detail = not oil_detail
				require("oil").set_columns(oil_detail and { "icon", { "size", highlight = "String" } } or { "icon" })
			end,
		},
	},
	view_options = {
		show_hidden = true,
	},
	float = {
		border = "rounded",
		win_options = {
			winblend = 0,
		},
		max_width = 0.75,
		max_height = 0.75,
	},
	preview_win = {
		update_on_cursor_moved = true,
		-- Only read the visible lines into a scratch buffer (no LSP/autocmds attach)
		preview_method = "fast_scratch",
		-- Skip binaries/media and big files: nothing useful to see, and they stall
		disable_preview = function(filename)
			local ext = filename:match("%.([^./]+)$")
			if ext and oil_no_preview_ext[ext:lower()] then
				return true
			end
			local stat = vim.uv.fs_stat(filename)
			return stat ~= nil and stat.size > 512 * 1024
		end,
		win_options = {

			cursorline = false,
			foldenable = false,
			spell = false,
			list = false,
		},
	},
	-- Tell LSP servers about renames/moves so imports get updated
	lsp_file_methods = {
		enabled = true,
		timeout_ms = 1000,
		autosave_changes = true,
	},
})

require("nvim-ts-autotag").setup({
	opts = {
		enable_close = true, -- <div> → <div></div>
		enable_rename = true, -- rename the opening tag, the closing tag follows
		enable_close_on_slash = true, -- typing </ completes the closing tag
	},
})
