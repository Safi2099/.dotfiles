return {
    { -- Autocompletion
        "saghen/blink.cmp",
        event = "InsertEnter",
        version = "v1.*",

        ---@module 'blink.cmp'
        ---@type blink.cmp.Config
        opts = {
            keymap = { preset = "super-tab" },
            appearance = { nerd_font_variant = "mono" },

            sources = {
                default = { "lsp", "path", "snippets" },
            },

            -- Use the native Neovim snippet engine (0.10+)
            snippets = { preset = "default" },

            completion = {
                documentation = { auto_show = false, auto_show_delay_ms = 500 },
            },
            signature = { enabled = true },
        },
    },
}
