-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear search highlights and multicursors on <Esc>
vim.keymap.set("n", "<Esc>", function()
    vim.cmd("nohlsearch")
    vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
end)

-- Diagnostic Config & Keymaps
-- See :help vim.diagnostic.Opts
vim.diagnostic.config({
    update_in_insert = false,
    severity_sort = true,
    float = { border = "rounded", source = "if_many" },
    underline = { severity = vim.diagnostic.severity.ERROR },

    -- Can switch between these as you prefer
    virtual_text = true, -- Text shows up at the end of the line
    virtual_lines = false, -- Text shows up underneath the line, with virtual lines

    -- Auto open the float, so you can easily read the errors when jumping with `[d` and `]d`
    jump = {
        on_jump = function(diagnostic, bufnr)
            if diagnostic then
                vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
            end
        end,
    },
})

vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Disable arrow keys in normal mode
vim.keymap.set("n", "<left>", '<cmd>echo "Use h to left!!"<CR>')
vim.keymap.set("n", "<right>", '<cmd>echo "Use l to right!!"<CR>')
vim.keymap.set("n", "<up>", '<cmd>echo "Use k to up!!"<CR>')
vim.keymap.set("n", "<down>", '<cmd>echo "Use j to down!!"<CR>')

-- Make the cursor get automatically centered when doing CTRL+D and CTRL+U
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "<C-d>", "<C-d>zz")

-- Make CTRL + Backspace delete words in insert mode
vim.keymap.set("i", "<C-BS>", "<C-w>", { desc = "Delete by word" })
vim.keymap.set({ "i", "c" }, "<C-h>", "<C-w>", { noremap = true, silent = true })
