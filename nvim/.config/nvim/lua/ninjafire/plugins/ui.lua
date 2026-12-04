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

require("snacks").setup({
	indent = { enabled = true },
	scroll = { enabled = false },
	picker = {
		ui_select = true,
		enabled = true,
		sources = {
			files = { hidden = true },
			grep = { hidden = true },
		},
		layouts = {
			default = { layout = { width = 0.9, height = 0.9 } },
		},
	},
	notifier = { enabled = true },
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
