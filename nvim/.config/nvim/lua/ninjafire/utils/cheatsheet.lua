-- Floating cheat sheet of this config's keymaps.
-- Open/close with <leader>? or :Cheatsheet. Inside: / to search, q or <Esc> to close.

local M = {}

---@type { [1]: string, [2]: { [1]: string, [2]: string }[] }[]
M.sections = {
	{ "General", {
		{ "<Space>", "Leader key" },
		{ "<leader>?", "Toggle this cheat sheet" },
		{ "WW / QQ", "Force write / force quit" },
		{ "Q", "Close buffer (:bd)" },
		{ "E / B", "End / start of line" },
		{ "<C-c>", "Clear search highlight" },
		{ "x", "Delete char without yanking" },
		{ "dq", "Duplicate line" },
		{ "<leader>j / <leader>Y", "Yank to system clipboard / yank line" },
		{ "<leader>v / <leader>a", "Yank whole file / select whole file" },
		{ "<leader>p (visual)", "Paste without losing register" },
		{ "<leader>d", "Delete without yanking" },
		{ "<leader>cl", "Insert console.log(<word>) below" },
		{ "< / > (visual)", "Indent and keep selection" },
		{ "<F3>", "Toggle statusline" },
	} },
	{ "Windows, tabs, buffers", {
		{ "ss / sv", "Split horizontal / vertical" },
		{ "sh sj sk sl", "Move to window left/down/up/right" },
		{ "Opt+Arrows", "Resize window (left Option = Alt)" },
		{ "er", "New tab" },
		{ "<Tab> / <S-Tab>", "Next / previous tab" },
		{ "<C-l> / <C-k>", "Next / previous buffer" },
		{ "\\\\", "Buffer picker (jumps to open window)" },
		{ "<C-h>", "Previous quickfix item (:cnext has no key)" },
	} },
	{ "Picker (snacks)", {
		{ ";f", "Find files (incl. hidden)" },
		{ ";r", "Live grep (incl. hidden)" },
		{ ";;", "Resume last picker" },
		{ ";e", "Diagnostics" },
		{ ";c", "LSP incoming calls" },
		{ ";h", "Git diff hunks" },
		{ ";n", "Notification history" },
		{ "<leader>li", "LSP info" },
		{ ":lua Snacks.picker()", "List every picker" },
		{ "in picker: <C-n>/<C-p>", "Move" },
		{ "in picker: <C-v>/<C-s>/<C-t>", "Open in vsplit / split / tab" },
		{ "in picker: <Tab>", "Mark several items" },
		{ "in picker: <C-q>", "Send to quickfix" },
		{ "in picker: <A-h>/<A-i>", "Toggle hidden / ignored files" },
		{ "in picker: <A-p>", "Toggle preview" },
		{ "in picker: <Esc> then ?", "Show all picker keys" },
	} },
	{ "LSP", {
		{ "gd / gD", "Definition / declaration" },
		{ "gy", "Type definition" },
		{ "gr", "References" },
		{ "gI", "Source definition (real JS, not .d.ts)" },
		{ "K", "Hover docs" },
		{ "gK / <C-k> (insert)", "Signature help" },
		{ "<C-j>", "Next diagnostic (with float)" },
		{ "[d / ]d", "Previous / next diagnostic" },
		{ "<C-w>d", "Diagnostic float" },
		{ ";d", "Toggle diagnostic virtual lines" },
		{ "<leader>ca", "Code action" },
		{ "<leader>cr", "Rename symbol (project-wide)" },
		{ "<leader>cR", "Rename file (updates imports)" },
		{ "<leader>ih", "Toggle inlay hints" },
		{ "]] / [[", "Next / previous reference of word" },
		{ "gO", "Document symbols" },
		{ ":Mason", "Installer UI (i install, U update all)" },
	} },
	{ "Completion (blink.cmp)", {
		{ "<C-space>", "Open menu / toggle docs" },
		{ "<C-n> / <C-p>", "Next / previous item" },
		{ "<C-y>", "Accept (Enter does NOT accept)" },
		{ "<C-e>", "Close menu" },
		{ "<C-b> / <C-f>", "Scroll docs" },
		{ "<Tab> / <S-Tab>", "Next / previous snippet placeholder" },
		{ "cmdline: <Tab> / <C-y>", "Cycle / accept" },
	} },
	{ "Formatting (conform)", {
		{ ":w", "Format on save (prettierd here)" },
		{ "<leader>f", "Format now (waits)" },
		{ "<leader>cf", "Format in background" },
		{ "gq{motion}", "Format a range" },
		{ ":FormatToggle", "Format-on-save off/on (global)" },
		{ ":FormatToggle!", "Format-on-save off/on (buffer)" },
		{ ":ConformInfo", "Which formatter runs" },
	} },
	{ "Text objects (mini.ai)", {
		{ "f", "Function call   e.g. vif, daf" },
		{ "a", "Argument        e.g. cia, daa" },
		{ "b", "Any bracket     e.g. cib" },
		{ "q", "Any quote       e.g. ciq" },
		{ "t", "Tag             e.g. cit, dat" },
		{ "?", "Ask for delimiters" },
		{ "in( / il(", "Next / last object, e.g. cin(" },
		{ "g[ / g]", "Jump to start / end of object" },
	} },
	{ "Editing", {
		{ "Opt+h/j/k/l", "Move line / selection (mini.move)" },
		{ "auto pairs", "() [] {} \"\" '' `` close automatically" },
		{ "TODO FIXME HACK NOTE", "Highlighted; hex colors get swatches" },
		{ "za / zc / zo", "Toggle / close / open fold" },
		{ "zM / zR", "Close / open all folds" },
		{ ":InspectTree / :Inspect", "Treesitter tree / highlight under cursor" },
	} },
	{ "Files (oil)", {
		{ "-", "Open Oil in current window" },
		{ "sf", "Open Oil float with preview" },
		{ "edit + :w", "Rename / delete / create / move files" },
		{ "<CR>", "Open" },
		{ "h or -", "Parent directory" },
		{ "q", "Close" },
		{ "<C-s> / <C-h> / <C-t>", "Open in vsplit / split / tab" },
		{ "<C-p>", "Preview" },
		{ "<C-l>", "Refresh" },
		{ "_ / `", "Go to cwd / cd here" },
		{ "gs / g.", "Sort / toggle hidden" },
		{ "gx", "Open with system app" },
		{ "g?", "Help" },
	} },
	{ "Git (gitsigns + mini.diff)", {
		{ "]h / [h", "Next / previous hunk (gitsigns)" },
		{ "<leader>gp", "Preview hunk" },
		{ "<leader>gs", "Stage hunk" },
		{ "<leader>gr", "Reset hunk" },
		{ "<leader>gb", "Blame popup" },
		{ "<leader>gB", "Toggle inline blame" },
		{ "<leader>go", "Toggle inline diff overlay (mini.diff)" },
		{ "]c / [c", "Next / previous hunk (mini.diff)" },
		{ "[H / ]H", "First / last hunk" },
		{ "ghgh / gHgh", "Stage / reset hunk under cursor" },
		{ "dgh / ygh", "Delete / yank hunk (text object)" },
	} },
	{ "CodeDiff", {
		{ "<leader>gd", "Open :CodeDiff (repo changes)" },
		{ ":CodeDiff main", "Compare branch/commit with working tree" },
		{ ":CodeDiff main HEAD", "Compare two revisions" },
		{ ":CodeDiff --staged", "Staged changes only" },
		{ ":CodeDiff history", "Commit history" },
		{ ":CodeDiff pr 512", "Review a GitHub PR" },
		{ "]c / [c", "Next / previous hunk" },
		{ "]f / [f", "Next / previous file" },
		{ "do / dp", "Get / put change" },
		{ "-", "Stage / unstage file" },
		{ "<leader>hs/hu/hr", "Stage / unstage / discard hunk" },
		{ "gc / t", "Compact mode / switch layout" },
		{ "<leader>b / <leader>e", "Toggle / focus explorer" },
		{ "S / U / X", "Explorer: stage all / unstage all / restore" },
		{ "q / g?", "Quit / help" },
		{ "]x / [x", "Conflicts: next / previous" },
		{ "<leader>ct/co/cb/cx", "Take theirs / ours / both / none" },
	} },
}

local ns = vim.api.nvim_create_namespace("ninjafire_cheatsheet")
local state = { win = nil }

local function set_highlights()
	vim.api.nvim_set_hl(0, "CheatsheetHeader", { link = "Title", default = true })
	vim.api.nvim_set_hl(0, "CheatsheetKey", { link = "Special", default = true })
	vim.api.nvim_set_hl(0, "CheatsheetRule", { link = "Comment", default = true })
end

---@return string[] lines, table[] marks
local function render(width)
	local key_w = 0
	for _, section in ipairs(M.sections) do
		for _, item in ipairs(section[2]) do
			key_w = math.max(key_w, vim.fn.strdisplaywidth(item[1]))
		end
	end

	local lines, marks = {}, {}
	local function add(line, hl)
		lines[#lines + 1] = line
		if hl then
			for _, h in ipairs(hl) do
				marks[#marks + 1] = { #lines - 1, h[1], h[2], h[3] }
			end
		end
	end

	add("  / search   q close", { { 0, -1, "CheatsheetRule" } })
	for _, section in ipairs(M.sections) do
		add("")
		local title = "  " .. section[1] .. " "
		local rule = string.rep("─", math.max(0, width - vim.fn.strdisplaywidth(title) - 2))
		add(title .. rule, {
			{ 0, #title, "CheatsheetHeader" },
			{ #title, -1, "CheatsheetRule" },
		})
		for _, item in ipairs(section[2]) do
			local key = item[1]
			local pad = string.rep(" ", key_w - vim.fn.strdisplaywidth(key))
			local line = "    " .. key .. pad .. "   " .. item[2]
			add(line, { { 4, 4 + #key, "CheatsheetKey" } })
		end
	end
	return lines, marks
end

function M.close()
	if state.win and vim.api.nvim_win_is_valid(state.win) then
		vim.api.nvim_win_close(state.win, true)
	end
	state.win = nil
end

function M.open()
	set_highlights()

	local width = math.min(100, math.floor(vim.o.columns * 0.8))
	local height = math.floor(vim.o.lines * 0.85)
	local lines, marks = render(width)

	local buf = vim.api.nvim_create_buf(false, true)
	vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
	for _, m in ipairs(marks) do
		local row, start_col, end_col, hl = m[1], m[2], m[3], m[4]
		if end_col == -1 then
			end_col = #lines[row + 1]
		end
		vim.api.nvim_buf_set_extmark(buf, ns, row, start_col, { end_col = end_col, hl_group = hl })
	end
	vim.bo[buf].modifiable = false
	vim.bo[buf].bufhidden = "wipe"
	vim.bo[buf].filetype = "cheatsheet"

	state.win = vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		width = width,
		height = math.min(height, #lines),
		row = math.floor((vim.o.lines - math.min(height, #lines)) / 2) - 1,
		col = math.floor((vim.o.columns - width) / 2),
		style = "minimal",
		border = "rounded",
		title = " Cheatsheet ",
		title_pos = "center",
	})
	vim.wo[state.win].cursorline = true
	vim.wo[state.win].wrap = false

	for _, lhs in ipairs({ "q", "<Esc>" }) do
		vim.keymap.set("n", lhs, M.close, { buffer = buf, nowait = true, silent = true })
	end
	vim.api.nvim_create_autocmd("WinLeave", { buffer = buf, once = true, callback = M.close })
end

function M.toggle()
	if state.win and vim.api.nvim_win_is_valid(state.win) then
		M.close()
	else
		M.open()
	end
end

return M
