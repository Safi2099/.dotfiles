-- Oil.nvim setup
return {
    {
        "stevearc/oil.nvim",
        lazy = false,
        ---@module 'oil'
        ---@type oil.SetupOpts
        opts = {
            keymaps = {
                ["<C-h>"] = false,
                ["<C-l>"] = false,
                ["<C-1>"] = { "actions.select", opts = { horizontal = true } },
                ["<C-2>"] = "actions.refresh",
            },
        },
        keys = {
            { "-", "<CMD>Oil<CR>", desc = "Open parent directory" },
        },
    },
}
