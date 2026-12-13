-- ":Telescope colorscheme" for all colorschemes

return {
    {
        "sainnhe/gruvbox-material",
        lazy = true,
        -- priority = 1000,
        config = function()
            vim.cmd.colorscheme("gruvbox-material")
        end,
    },

    {
        "folke/tokyonight.nvim",
        lazy = true,
        -- priority = 1000,
        config = function()
            vim.cmd.colorscheme("tokyonight-night")
        end,
    },

    {
        "rose-pine/neovim",
        name = "rose-pine",
        lazy = false,
        priority = 1000,
        config = function()
            vim.cmd.colorscheme("rose-pine")
        end,
    },

    {
        "rebelot/kanagawa.nvim",
        lazy = true,
        -- priority = 1000,
        config = function()
            vim.cmd.colorscheme("kanagawa")
        end,
    },

    {
        "catppuccin/nvim",
        name = "catppuccin",
        lazy = true,
        -- priority = 1000,
        config = function()
            vim.cmd.colorscheme("catppuccin")
        end,
    },

    {
        "navarasu/onedark.nvim",
        lazy = true,
        -- priority = 1000,
        config = function()
            require("onedark").setup({
                style = "dark",
            })
            require("onedark").load()
        end,
    },
}
