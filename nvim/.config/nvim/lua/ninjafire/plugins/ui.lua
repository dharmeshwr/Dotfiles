require("cendre").setup({
    background = "hard", -- "hard" | "medium" | "soft"
    transparent = true,
    dim_inactive = false,
    italic_comments = true,
    italic_virtual_text = false,
})

vim.cmd.colorscheme("cendre")

require("mini.icons").setup()
require("mini.icons").mock_nvim_web_devicons()

require("ninjafire.utils.tabline").setup()

require("mini.statusline").setup({ use_icons = true })

local cendre = require("cendre").colors

require("incline").setup({
    window = {
        zindex = 10,
        margin = { horizontal = 1, vertical = 0 },
    },
    hide = { cursorline = "smart" },
    highlight = {
        groups = {
            InclineNormal = { guifg = cendre.fg, guibg = cendre.bg2 },
            InclineNormalNC = { guifg = cendre.comment, guibg = cendre.bg1 },
        },
    },
    render = function(props)
        local name = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
        if name == "" then
            name = "[No Name]"
        end
        local icon, icon_hl = MiniIcons.get("file", name)
        local modified = vim.bo[props.buf].modified
        return {
            " ",
            { icon, group = props.focused and icon_hl or nil },
            " ",
            { name, gui = modified and "bold,italic" or "bold" },
            modified and { " ●", guifg = cendre.ember } or "",
            " ",
        }
    end,
})

-- Lockfiles the file/grep pickers skip (deps/build dirs are already skipped via .gitignore)
local picker_exclude = {
	"pnpm-lock.yaml",
	"package-lock.json",
	"yarn.lock",
	"bun.lock",
	"bun.lockb",
}

require("snacks").setup({
	bigfile = { enabled = true }, -- disable treesitter/LSP/etc. on huge files
	indent = { enabled = true, animate = { enabled = false } },
	scroll = { enabled = false },
	picker = {
		ui_select = true,
		enabled = true,
		-- No preview pane by default (press <A-p> inside a picker to show it)
		layout = { preview = false },
		sources = {
			-- Short rows (just paths) -> small window
			files = {
				hidden = true,
				exclude = picker_exclude,
				layout = { layout = { width = 0.5, height = 0.5 } },
				matcher = {
					frecency = true, -- files you open often/recently float to the top
					sort_empty = true, -- apply that ordering before you type anything too
				},
			},
			buffers = { layout = { layout = { width = 0.5, height = 0.5 } } },
			grep = { hidden = true, exclude = picker_exclude },
		},
		layouts = {
			-- Everything else (grep, diagnostics, LSP lists, git hunks): path + code per row,
			-- 70% leaves room for the <A-p> preview. min_width lowered from snacks' 120.
			default = { layout = { width = 0.7, height = 0.7, min_width = 80 } },
			-- used instead of default when the terminal is < 120 columns wide
			vertical = { layout = { width = 0.7, height = 0.7 } },
		},
	},
	notifier = { enabled = false }, -- ui2 (options.lua) shows messages instead
	statuscolumn = { enabled = true },
	words = { enabled = true },
})

local hipatterns = require("mini.hipatterns")
hipatterns.setup({
    highlighters = {
        fixme = { pattern = "%f[%w]()FIXME()%f[%W]", group = "MiniHipatternsFixme" },
        hack = { pattern = "%f[%w]()HACK()%f[%W]", group = "MiniHipatternsHack" },
        todo = { pattern = "%f[%w]()TODO()%f[%W]", group = "MiniHipatternsTodo" },
        note = { pattern = "%f[%w]()NOTE()%f[%W]", group = "MiniHipatternsNote" },
        hex_color = hipatterns.gen_highlighter.hex_color(),
    },
})
