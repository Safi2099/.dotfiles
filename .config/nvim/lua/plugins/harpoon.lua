return {
    {
        "ThePrimeagen/harpoon",
        event = "VeryLazy",
        branch = "harpoon2",
        dependencies = { "nvim-lua/plenary.nvim" },

        config = function()
            local harpoon = require("harpoon")
            harpoon:setup()

            -- Set keymap for marking files and viewing marked files
            vim.keymap.set("n", "<leader>a", function()
                harpoon:list():add()
            end, { desc = "Add Harpoon Marker" })
            vim.keymap.set("n", "<C-e>", function()
                harpoon.ui:toggle_quick_menu(harpoon:list())
            end)

            -- Set keymaps for navigating Harpoon list
            vim.keymap.set("n", "<C-h>", function()
                harpoon:list():select(1)
            end)

            vim.keymap.set("n", "<C-j>", function()
                harpoon:list():select(2)
            end)

            vim.keymap.set("n", "<C-k>", function()
                harpoon:list():select(3)
            end)

            vim.keymap.set("n", "<C-l>", function()
                harpoon:list():select(4)
            end)
        end,
    },
}
