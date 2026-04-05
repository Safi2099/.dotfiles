-- ":Telescope colorscheme" for all colorschemes

return {
    {
        "folke/tokyonight.nvim",
        lazy = true,
        -- priority = 1000,
        config = function()
            vim.cmd.colorscheme("tokyonight-night")
        end,
    },
    { "rose-pine/neovim", name = "rose-pine", lazy = true },
    { "rebelot/kanagawa.nvim", lazy = true },
    { "catppuccin/nvim", name = "catppuccin", lazy = true },
    {
        "sainnhe/gruvbox-material",
        lazy = false,
        priority = 1000,
        config = function()
            vim.cmd.colorscheme("gruvbox-material")
        end,
    },
}
