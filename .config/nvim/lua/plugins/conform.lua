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
            format_on_save = { timeout_ms = 500 },

            formatters_by_ft = {
                lua = { "stylua" },
                python = { "ruff_organize_imports", "ruff_format" },
                javascript = { "biome-check" },
                typescript = { "biome-check" },
                typescriptreact = { "biome-check" },
                json = { "biome" },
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
