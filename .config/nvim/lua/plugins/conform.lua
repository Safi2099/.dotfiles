return {
    { -- Autoformat
        "stevearc/conform.nvim",
        event = { "BufWritePre" },
        cmd = { "ConformInfo" },
        keys = {
            {
                "<leader>f",
                function()
                    require("conform").format({ async = true })
                end,
                mode = "",
                desc = "[F]ormat buffer",
            },
        },
        opts = {
            notify_on_error = false,
            format_on_save = { timeout = 500 },

            -- format_on_save = function(bufnr)
            --     -- Disable "format_on_save lsp_fallback" for languages that don't
            --     -- have a well standardized coding style. You can add additional
            --     -- languages here or re-enable it for the disabled ones.
            --     local disable_filetypes = { c = true, cpp = true }
            --     if disable_filetypes[vim.bo[bufnr].filetype] then
            --         return nil
            --     else
            --         return {
            --             timeout_ms = 500,
            --             lsp_format = "fallback",
            --         }
            --     end
            -- end,

            formatters_by_ft = {
                lua = { "stylua" },
                python = {
                    "ruff_organize_imports",
                    "ruff_format",
                },
                javascript = { "prettierd" },
                html = {},
                css = {},
                markdown = {},
                c = { "clang-format" },
                cpp = { "clang-format" },
            },

            formatters = {
                ["clang-format"] = {
                    prepend_args = {
                        "-style={ AllowShortLoopsOnASingleLine: true, AllowShortFunctionsOnASingleLine: Empty, BraceWrapping: { AfterCaseLabel: true, AfterControlStatement: true, AfterFunction: true, AfterStruct: true, BeforeElse: true, BeforeWhile: true }, BreakBeforeBraces: Custom, ColumnLimit: 100, IndentCaseLabels: true, IndentWidth: 4, SpaceAfterCStyleCast: true, TabWidth: 4 }",
                    },
                },
            },
        },
    },
}
