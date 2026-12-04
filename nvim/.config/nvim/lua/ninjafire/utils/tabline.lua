-- Minimal tabline built on the cendre palette. No separators: each tab is a
-- padded block, the active one lifted onto the editor background.

local M = {}

local MAX_NAME = 20
local PAD = "  "
local MODIFIED = "●"

-- Icon highlight groups are created on demand (icon colour + tab background)
-- and cleared whenever the colorscheme changes.
local icon_groups = {}

local function colors()
    local ok, cendre = pcall(require, "cendre")
    if ok and cendre.colors then
        return cendre.colors
    end
    return require("cendre.palette").colors
end

-- Background for the bar and inactive tabs: none when cendre is transparent,
-- so the terminal background shows through.
local function bar_bg()
    local ok, cendre = pcall(require, "cendre")
    if ok and cendre.config and cendre.config.transparent then
        return "NONE"
    end
    return colors().bg_deep
end

local function set_highlights()
    local c = colors()
    local hl = vim.api.nvim_set_hl
    local bg = bar_bg()

    hl(0, "TabLineFill", { bg = bg })
    hl(0, "TabLineActive", { fg = c.fg, bg = c.bg1, bold = true })
    hl(0, "TabLineInactive", { fg = c.comment, bg = bg })
    hl(0, "TabLineModActive", { fg = c.ember, bg = c.bg1 })
    hl(0, "TabLineModInactive", { fg = c.ember, bg = bg })

    icon_groups = {}
end

---Highlight group for an icon: keep its colour, use the tab's background.
local function icon_hl(group, active)
    local key = group .. (active and "A" or "I")
    if icon_groups[key] then
        return icon_groups[key]
    end

    local c = colors()
    local src = vim.api.nvim_get_hl(0, { name = group, link = false })
    local name = "TabLineIcon" .. key
    vim.api.nvim_set_hl(0, name, {
        fg = active and src.fg or c.comment,
        bg = active and c.bg1 or bar_bg(),
    })
    icon_groups[key] = name
    return name
end

local function truncate(s)
    if vim.fn.strchars(s) > MAX_NAME then
        return vim.fn.strcharpart(s, 0, MAX_NAME - 1) .. "…"
    end
    return s
end

---@return string name, string icon, string icon_group
local function buf_label(bufnr)
    local name = vim.api.nvim_buf_get_name(bufnr)
    local bt, ft = vim.bo[bufnr].buftype, vim.bo[bufnr].filetype

    if bt == "terminal" then
        return "terminal", "", "Normal"
    end
    if ft == "oil" then
        local dir = vim.fn.fnamemodify(name:gsub("^oil://", ""), ":~")
        return truncate(dir), "", "Directory"
    end
    if name == "" then
        return "[No Name]", "", "Normal"
    end

    local file = vim.fn.fnamemodify(name, ":t")
    local icon, group = "", "Normal"
    if _G.MiniIcons then
        icon, group = MiniIcons.get("file", file)
    end
    return truncate(file), icon, group
end

local function render_tab(tabnr, active)
    local wins = vim.fn.tabpagebuflist(tabnr)
    local bufnr = wins[vim.fn.tabpagewinnr(tabnr)]
    if not bufnr then
        return ""
    end

    local name, icon, group = buf_label(bufnr)
    local base = active and "%#TabLineActive#" or "%#TabLineInactive#"
    local mod = ""
    if vim.bo[bufnr].modified then
        mod = " %#" .. (active and "TabLineModActive" or "TabLineModInactive") .. "#" .. MODIFIED
    end

    return table.concat({
        "%", tabnr, "T", -- clickable
        base, PAD,
        "%#", icon_hl(group, active), "#", icon, " ",
        base, name,
        mod,
        base, PAD,
        "%T",
    })
end

function M.render()
    local ok, out = pcall(function()
        local parts, current = {}, vim.fn.tabpagenr()
        for tabnr = 1, vim.fn.tabpagenr("$") do
            parts[#parts + 1] = render_tab(tabnr, tabnr == current)
        end
        return table.concat(parts) .. "%#TabLineFill#"
    end)
    return ok and out or "%#TabLineFill#"
end

function M.setup()
    set_highlights()
    vim.api.nvim_create_autocmd("ColorScheme", {
        group = vim.api.nvim_create_augroup("NinjafireTabline", { clear = true }),
        callback = set_highlights,
    })
    vim.o.tabline = "%!v:lua.require'ninjafire.utils.tabline'.render()"
end

return M
