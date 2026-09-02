return {
    {
        -- Main LSP Configuration
        "neovim/nvim-lspconfig",
        dependencies = {
            { "williamboman/mason.nvim", opts = {} },
            "williamboman/mason-lspconfig.nvim",
            "WhoIsSethDaniel/mason-tool-installer.nvim",

            -- Allows extra capabilities provided by blink.cmp
            "saghen/blink.cmp",
        },
        config = function()
            -- Pre-create highlight group so LspDetach never crashes if a client detaches early
            local highlight_augroup = vim.api.nvim_create_augroup("kickstart-lsp-highlight", { clear = false })

            -- Autocommand for LSP Attachment (Keymaps & Highlighting)
            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("kickstart-lsp-attach", { clear = true }),
                callback = function(event)
                    local map = function(keys, func, desc, mode)
                        mode = mode or "n"
                        vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
                    end

                    map("grn", vim.lsp.buf.rename, "[R]e[n]ame")
                    map("gra", vim.lsp.buf.code_action, "[G]oto Code [A]ction", { "n", "x" })
                    map("grD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")

                    local client = vim.lsp.get_client_by_id(event.data.client_id)

                    -- Document Highlighting
                    if client and client:supports_method("textDocument/documentHighlight", event.buf) then
                        vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
                            buffer = event.buf,
                            group = highlight_augroup,
                            callback = vim.lsp.buf.document_highlight,
                        })

                        vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
                            buffer = event.buf,
                            group = highlight_augroup,
                            callback = vim.lsp.buf.clear_references,
                        })
                    end

                    -- Toggle Inlay Hints
                    if client and client:supports_method("textDocument/inlayHint", event.buf) then
                        map("<leader>th", function()
                            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
                        end, "[T]oggle Inlay [H]ints")
                    end
                end,
            })

            -- Clear highlights safely on detach
            vim.api.nvim_create_autocmd("LspDetach", {
                group = vim.api.nvim_create_augroup("kickstart-lsp-detach", { clear = true }),
                callback = function(event)
                    vim.lsp.buf.clear_references()
                    pcall(vim.api.nvim_clear_autocmds, { group = "kickstart-lsp-highlight", buffer = event.buf })
                end,
            })

            local capabilities = require("blink.cmp").get_lsp_capabilities()

            -- 1. Custom / Non-Mason System Binaries (tsc & ty)
            local custom_servers = {
                tsc = {
                    cmd = { "tsc", "--lsp", "--stdio" },
                    filetypes = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
                    root_markers = { "tsconfig.json", "package.json", ".git" },
                },
                ty = {
                    cmd = { "ty", "server" },
                    filetypes = { "python" },
                    root_markers = { "pyproject.toml", "setup.py", "requirements.txt", ".git" },
                },
            }

            -- Enable custom binaries using native Nvim LSP API
            for name, opts in pairs(custom_servers) do
                opts.capabilities = vim.tbl_deep_extend("force", {}, capabilities, opts.capabilities or {})
                vim.lsp.config(name, opts)
                vim.lsp.enable(name)
            end

            -- 2. Standard Mason-Managed LSP Server Definitions
            local servers = {
                clangd = {},
                html = {},
                cssls = {},

                -- Global Ruff installation: Uses PATH binary
                ruff = {
                    cmd = { "ruff", "server" },
                },

                lua_ls = {
                    settings = {
                        Lua = {
                            diagnostics = { globals = { "vim" } },
                        },
                    },
                },
            }

            -- Tools managed by Mason
            local ensure_installed = {
                "html-lsp",
                "css-lsp",
                "stylua",
                "prettierd",
                "clangd",
                "clang-format",
            }

            require("mason-tool-installer").setup({ ensure_installed = ensure_installed })

            require("mason-lspconfig").setup({
                handlers = {
                    function(server_name)
                        local server = servers[server_name] or {}
                        server.capabilities = vim.tbl_deep_extend("force", {}, capabilities, server.capabilities or {})

                        -- Native LSP setup calls
                        vim.lsp.config(server_name, server)
                        vim.lsp.enable(server_name)
                    end,
                },
            })
        end,
    },
}
