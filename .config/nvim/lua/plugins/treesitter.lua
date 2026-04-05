-- lua/plugins/treesitter.lua

local ensure_installed = {
    "bash",
    "c",
    "css",
    "diff",
    "html",
    "javascript",
    "json",
    "lua",
    "luadoc",
    "markdown",
    "markdown_inline",
    "python",
    "query",
    "rust",
    "sql",
    "toml",
    "typescript",
    "vim",
    "vimdoc",
    "yaml",
}

local ignore_filetype = {
    "checkhealth",
    "lazy",
    "mason",
    "lazy_backdrop",
    "mason_backdrop",
    "snacks_dashboard",
    "snacks_notif",
    "snacks_win",
    "snacks_input",
    "snacks_picker_input",
    "TelescopePrompt",
    "alpha",
    "dashboard",
    "spectre_panel",
    "NvimTree",
    "undotree",
    "Outline",
    "sagaoutline",
    "copilot-chat",
    "vscode-diff-explorer",
    "oil",
    "TelescopeResults",
    "blink-cmp-menu",
    "blink-cmp-signature",
    "harpoon",
    "text",
}

return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        version = false,
        build = ":TSUpdate",

        config = function()
            local ts = require("nvim-treesitter")

            ts.setup({
                install_dir = vim.fn.stdpath("data") .. "/site",
            })

            -- ---------------------------------------------------------------
            -- ensure_installed  –  diff against what's actually on disk first.
            -- install() prints per-language noise even when it ends up being a
            -- no-op, so we never call it unless there is real work to do.
            -- ---------------------------------------------------------------
            local installed = {}
            for _, lang in ipairs(ts.get_installed()) do
                installed[lang] = true
            end

            local missing = {}
            for _, lang in ipairs(ensure_installed) do
                if not installed[lang] then
                    missing[#missing + 1] = lang
                end
            end

            if #missing > 0 then
                ts.install(missing, { summary = true })
            end

            -- ---------------------------------------------------------------
            -- auto_install + highlight  –  on every FileType we
            -- resolve the lang, install only if it's actually missing (same
            -- guard as above), then wire up the three features.
            -- ---------------------------------------------------------------
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("treesitter_auto", { clear = true }),
                callback = function(ev)
                    local lang = vim.treesitter.language.get_lang(ev.match) or ev.match
                    if not lang then
                        return
                    end

                    if vim.tbl_contains(ignore_filetype, lang) then
                        return
                    end

                    -- Only call install when the parser is genuinely absent.
                    -- get_installed() is a cheap in-memory lookup after the first
                    -- call; no I/O is involved.
                    local have = {}
                    for _, l in ipairs(ts.get_installed()) do
                        have[l] = true
                    end

                    if not have[lang] then
                        local ok, task = pcall(ts.install, { lang }, { summary = true })
                    end

                    -- Highlighting
                    pcall(vim.treesitter.start, ev.buf, lang)
                end,
            })
        end,
    },
}
