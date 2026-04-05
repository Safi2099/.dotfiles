-- Oil.nvim setup

return {
    {
        "stevearc/oil.nvim",
        ---@module 'oil'
        ---@type oil.SetupOpts
        opts = {},
        -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.

        config = function()
            require("oil").setup({
                keymaps = {
                    ["<C-h>"] = false,
                    ["<C-l>"] = false,
                    ["<C-1>"] = { "actions.select", opts = { horizontal = true } },
                    ["<C-2>"] = "actions.refresh",
                },
            })
            vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
        end,
    },
}
