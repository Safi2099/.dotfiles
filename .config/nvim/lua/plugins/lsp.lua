return {
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "WhoIsSethDaniel/mason-tool-installer.nvim",
            "saghen/blink.cmp",
        },
        config = function()
            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
                callback = function(event)
                    local client = vim.lsp.get_client_by_id(event.data.client_id)
                    if not client then
                        return
                    end

                    -- grn / gra / grr / gri / grt / gO are already Neovim defaults
                    vim.keymap.set("n", "grD", vim.lsp.buf.declaration, { buffer = event.buf, desc = "LSP: [G]oto [D]eclaration" })

                    if client:supports_method("textDocument/documentHighlight", event.buf) then
                        local group = vim.api.nvim_create_augroup("lsp-highlight-" .. event.buf, { clear = true })
                        vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
                            buffer = event.buf,
                            group = group,
                            callback = vim.lsp.buf.document_highlight,
                        })
                        vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
                            buffer = event.buf,
                            group = group,
                            callback = vim.lsp.buf.clear_references,
                        })
                    end

                    if client:supports_method("textDocument/inlayHint", event.buf) then
                        vim.keymap.set("n", "<leader>th", function()
                            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
                        end, { buffer = event.buf, desc = "LSP: [T]oggle Inlay [H]ints" })
                    end
                end,
            })

            vim.api.nvim_create_autocmd("LspDetach", {
                group = vim.api.nvim_create_augroup("lsp-detach", { clear = true }),
                callback = function(event)
                    vim.lsp.buf.clear_references()
                    pcall(vim.api.nvim_del_augroup_by_name, "lsp-highlight-" .. event.buf)
                end,
            })

            -- Applies to every server
            vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })

            -- Servers not shipped in nvim-lspconfig / installed outside Mason
            vim.lsp.config("tsc", {
                cmd = { "tsc", "--lsp", "--stdio" },
                filetypes = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
                root_markers = { "tsconfig.json", "package.json", ".git" },
            })

            vim.lsp.config("ty", {
                cmd = { "ty", "server" },
                filetypes = { "python" },
                root_markers = { "pyproject.toml", "setup.py", "requirements.txt", ".git" },
            })

            require("mason-tool-installer").setup({
                ensure_installed = { "html-lsp", "css-lsp", "clangd", "clang-format", "stylua", "biome" },
            })

            -- ruff's default cmd is already `ruff server`
            vim.lsp.enable({ "clangd", "html", "cssls", "ruff", "ty", "tsc", "biome" })
        end,
    },
}
