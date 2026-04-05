-- Git related plugins

return {
    {
        "akinsho/git-conflict.nvim",
        event = "VeryLazy",
        version = "*",
        config = function()
            require("git-conflict").setup({
                -- Turn this off so the plugin stops calling the deprecated function
                disable_diagnostics = false,
                default_mappings = true,
            })

            -- Manually handle the diagnostics using the new API
            vim.api.nvim_create_autocmd("User", {
                pattern = "GitConflictDetected",
                callback = function()
                    vim.diagnostic.enable(false, { bufnr = 0 })
                    vim.schedule(function()
                        print("Conflicts detected: Diagnostics disabled")
                    end)
                end,
            })

            vim.api.nvim_create_autocmd("User", {
                pattern = "GitConflictResolved",
                callback = function()
                    vim.diagnostic.enable(true, { bufnr = 0 })
                end,
            })
        end,
    },
}
