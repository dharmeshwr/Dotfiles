-- Extra a/i text objects: functions, args, quotes, brackets, tags, ...
require("mini.ai").setup()

-- Auto-close brackets and quotes
require("mini.pairs").setup({
    modes = { insert = true, command = true, terminal = false },
})

-- Git signs in the sign column (hunk preview, blame, staging)
require("gitsigns").setup({
    current_line_blame = true, -- inline "author, date - summary" on the cursor line
    on_attach = function(bufnr)
        local gs = require("gitsigns")
        local function map(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
        end

        map("]h", function() gs.nav_hunk("next") end, "Next git hunk")
        map("[h", function() gs.nav_hunk("prev") end, "Prev git hunk")
        map("<leader>gb", function() gs.blame_line({ full = true }) end, "Blame line (popup)")
        map("<leader>gB", gs.toggle_current_line_blame, "Toggle inline blame")
        map("<leader>gp", gs.preview_hunk, "Preview hunk")
        map("<leader>gr", gs.reset_hunk, "Reset hunk")
        map("<leader>gs", gs.stage_hunk, "Stage hunk")
    end,
})

-- Inline diff overlay (git-diff style view inside the buffer)
require("mini.diff").setup({
    view = {
        style = "sign",
        -- Same glyphs as gitsigns so the sign column looks identical whichever wins
        signs = { add = "┃", change = "┃", delete = "▁" },
    },
    mappings = {
        -- same keymaps as codediff.nvim (]h/[h stay with gitsigns)
        goto_next = "]c",
        goto_prev = "[c",
    },
})
vim.api.nvim_set_hl(0, "MiniDiffSignAdd", { link = "GitSignsAdd" })
vim.api.nvim_set_hl(0, "MiniDiffSignChange", { link = "GitSignsChange" })
vim.api.nvim_set_hl(0, "MiniDiffSignDelete", { link = "GitSignsDelete" })

vim.keymap.set("n", "<leader>go", function()
    MiniDiff.toggle_overlay()
end, { desc = "Toggle diff overlay" })

-- VSCode-style side-by-side diff / review workspace
vim.keymap.set("n", "<leader>gd", "<cmd>CodeDiff<CR>", { desc = "CodeDiff (repo changes)" })

-- Move lines/selections with Alt+h/j/k/l (normal and visual)
require("mini.move").setup()

-- File explorer
require("oil").setup({
    default_file_explorer = true,
    skip_confirm_for_simple_edits = true,
    columns = {
        "icon",
        { "permissions", highlight = "Type" },
        { "size", highlight = "String" },
        { "mtime", highlight = "Keyword" },
    },
    keymaps = {
        ["h"] = { "actions.parent", mode = "n" },
        ["q"] = { "actions.close", mode = "n" },
    },
    view_options = {
        show_hidden = true,
    },
    float = {
        border = "rounded",
        win_options = {
            winblend = 0,
        },
        max_width = 200,
    },
    preview_win = {
        update_on_cursor_moved = true,
    },
    -- Tell LSP servers about renames/moves so imports get updated
    lsp_file_methods = {
        enabled = true,
        timeout_ms = 1000,
        autosave_changes = true,
    },
})
