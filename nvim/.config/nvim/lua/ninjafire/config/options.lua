-- Leader Key
vim.g.mapleader = " "      -- Set <Leader> key to space for custom shortcuts
vim.g.maplocalleader = " " -- Set local leader key (NEW)

-- General Settings
vim.scriptencoding = "utf-8"                     -- Set script encoding to UTF-8
vim.opt.encoding = "utf-8"                       -- Set internal encoding to UTF-8
vim.opt.fileencoding = "utf-8"                   -- Set file encoding to UTF-8
-- vim.o.cmdheight = 0                              -- Hide command line (0 = auto-hide in Neovim 0.9+)
vim.opt.title = true                             -- Show filename in window title
vim.opt.titlestring = "%t%( %M%) — %{fnamemodify(getcwd(), ':t')}" -- Short title: "file.tsx + — project"
vim.o.completeopt = "menuone,noselect,noinsert"  -- Better completion menu behavior
vim.o.conceallevel = 0                           -- Hide concealed text (useful for Markdown, LaTeX)
vim.opt.concealcursor = ""                       -- Don't hide cursor line markup
vim.opt.signcolumn = "yes"                       -- Always show sign column to avoid text shift
vim.opt.numberwidth = 1                          -- Minimum width for line number column
vim.opt.laststatus = 3                           -- Global statusline across all splits
vim.opt.termguicolors = true                     -- Enable 24-bit color (true color support)
-- vim.opt.lazyredraw = true                     -- Don't redraw during macros (off: conflicts with ui2)
vim.opt.synmaxcol = 300                          -- Syntax highlighting limit
vim.opt.backspace = { "start", "eol", "indent" } -- Make backspace behave normally in insert mode
vim.opt.clipboard:append("unnamedplus")          -- Use system clipboard for all yank/paste operations
vim.opt.hidden = true                            -- switch buffers without saving the current one
vim.opt.iskeyword:append("-")                    -- Treat dash as part of word
vim.opt.path:append("**")                        -- Include subdirectories in :find
vim.opt.mouse = "a"                              -- mouse support in all modes
vim.opt.errorbells = false                       -- No error bells
vim.opt.diffopt:append("linematch:60")           -- Makes diffs more readable and context-aware.
vim.opt.fillchars:append("diff:╱")               -- Fill deleted lines in diff view
vim.opt.exrc = true                              -- Load a trusted .nvim.lua from the current directory

vim.opt.redrawtime = 10000                       -- how long Neovim waits before stopping screen redraw
vim.opt.maxmempattern = 20000                    -- allows larger regex matches for syntax highlighting

-- Files & Backups
vim.opt.swapfile = false    -- Don't create swap files
vim.opt.backup = false      -- Don't create backup files
vim.opt.writebackup = false -- Don't create backup before writing
vim.opt.updatetime = 300    -- Faster completion
vim.o.undofile = true       -- Enable persistent undo (undo history saved between sessions)
vim.opt.undodir = vim.fn.expand("~/.cache/nvim/undodir") -- Undo directory
vim.fn.mkdir(vim.o.undodir, "p")                         -- Make sure it exists
vim.opt.timeoutlen = 500    -- Key timeout duration
vim.opt.ttimeoutlen = 0     -- Key code timeout
vim.opt.autoread = true     -- Auto reload files changed outside vim
vim.opt.autowrite = false   -- Don't auto save

-- Indentation & Formatting
vim.opt.autoindent = true             -- Maintain indent from current line
vim.opt.smartindent = true            -- Smarter indentation for code blocks
vim.opt.expandtab = true              -- Convert tabs to spaces
vim.opt.shiftwidth = 2                -- Indent width of 2 spaces
vim.opt.tabstop = 2                   -- A tab equals 2 spaces
vim.opt.softtabstop = 2               -- Soft tab stop
vim.opt.smarttab = true               -- Insert correct number of spaces with Tab
vim.opt.breakindent = true            -- Preserve indentation when wrapping lines
vim.opt.formatoptions:append({ "r" }) -- Continue comments with asterisks when pressing Enter

-- Fold
vim.opt.foldmethod = "indent" -- Fold by indentation (cheaper than treesitter foldexpr)
vim.opt.foldlevel = 99        -- Start with all folds open
vim.opt.foldenable = true     -- Enable folding

-- Search Settings
vim.opt.hlsearch = true                                                   -- Highlight all search matches
vim.opt.ignorecase = true                                                 -- Case-insensitive searching
vim.opt.smartcase = true                                                  -- Case sensitive if uppercase in search
vim.opt.incsearch = true                                                  -- Show matches as you type
vim.opt.inccommand = "split"
vim.opt.wildignore:append({ "*/node_modules/*", "*/.next/*", "*/git/*" }) -- Ignore node_modules when searching
vim.opt.wildignore:append({ "*.o", "*.obj", "*.pyc", "*.class", "*.jar" }) -- Ignore compiled files

-- Command-line completion
vim.opt.wildmode = "longest:full,full"

-- Visual Settings
vim.opt.number = true         -- Show absolute line numbers
vim.opt.relativenumber = true -- Show relative line numbers
vim.opt.wrap = false          -- Disable line wrapping
vim.opt.cursorline = true     -- Highlight current line
vim.opt.scrolloff = 10        -- Keep 10 lines visible above/below cursor
vim.opt.sidescrolloff = 8     -- Keep 8 columns visible left/right of cursor
vim.opt.showcmd = true        -- Show typed command in status bar
vim.opt.showmatch = true      -- Highlight matching brackets
vim.opt.matchtime = 2         -- How long to show matching bracket
vim.opt.winborder = "rounded" -- Default border style of floating windows
-- vim.opt.pumheight = 10     -- Popup menu height
-- vim.opt.pumblend = 10      -- Popup menu transparency
-- vim.opt.winblend = 0       -- Floating window transparency
-- vim.opt.colorcolumn = "120"

-- Cursor settings
vim.opt.guicursor =
  "n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50,a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor,sm:block-blinkwait175-blinkoff150-blinkon175"

-- Splits & Windows
vim.opt.splitbelow = true    -- Open new horizontal splits below
vim.opt.splitright = true    -- Open new vertical splits to the right
vim.opt.splitkeep = "cursor" -- Keep cursor aligned when opening splits

-- Built-in netrw
vim.g.netrw_keepdir = 0               -- Keep the current directory and the browsing directory synced
vim.g.netrw_localcopydircmd = "cp -r" -- Enable recursive copy of directories

-- Floating cmdline and messages
require("vim._core.ui2").enable({
  enable = true,
  msg = {
    targets = {
      [""] = "msg",
      empty = "cmd",
      bufwrite = "msg",
      confirm = "cmd",
      emsg = "pager",
      echo = "msg",
      echomsg = "msg",
      echoerr = "pager",
      completion = "cmd",
      list_cmd = "pager",
      lua_error = "pager",
      lua_print = "msg",
      progress = "pager",
      rpc_error = "pager",
      quickfix = "msg",
      search_cmd = "cmd",
      search_count = "cmd",
      shell_cmd = "pager",
      shell_err = "pager",
      shell_out = "pager",
      shell_ret = "msg",
      undo = "msg",
      verbose = "pager",
      wildlist = "cmd",
      wmsg = "msg",
      typed_cmd = "cmd",
    },
    cmd = { height = 0.5 },
    dialog = { height = 0.5 },
    msg = { height = 0.3, timeout = 5000 },
    pager = { height = 0.5 },
  },
})
