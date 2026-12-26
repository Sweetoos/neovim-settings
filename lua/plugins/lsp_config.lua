local servers = {
    "lua_ls", "ts_ls", "clangd", "ast_grep", "pyright", "ruff", "html", "cssls",
    "eslint", "gopls", "rust_analyzer", "bashls", "jsonls", "yamlls", "marksman", "cmake", "vue_ls",
}

return {
    { "mason-org/mason.nvim", version = "^2.0.0", opts = {} },
    {
        "mason-org/mason-lspconfig.nvim",
        version = "^2.0.0",
        dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig", "hrsh7th/cmp-nvim-lsp" },
        config = function()
            local on_attach = function(client, bufnr)
                local bufopts = { noremap = true, silent = true, buffer = bufnr }
                vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, bufopts)
                vim.keymap.set('n', 'gd', vim.lsp.buf.definition, bufopts)
                vim.keymap.set('n', 'K', vim.lsp.buf.hover, bufopts)
                vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, bufopts)
                -- vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, bufopts) -- Commented out to avoid conflict with Harpoon
                vim.keymap.set('n', '<space>wa', vim.lsp.buf.add_workspace_folder, bufopts)
                vim.keymap.set('n', '<space>wr', vim.lsp.buf.remove_workspace_folder, bufopts)
                vim.keymap.set('n', '<space>wl', function()
                    print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
                end, bufopts)
                vim.keymap.set('n', '<space>D', vim.lsp.buf.type_definition, bufopts)
                vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, bufopts)
                vim.keymap.set('n', '<space>ca', vim.lsp.buf.code_action, bufopts)
                vim.keymap.set('n', 'gr', vim.lsp.buf.references, bufopts)
            end

            local capabilities = require("cmp_nvim_lsp").default_capabilities()
            for _, server in ipairs(servers) do
                vim.lsp.config(server, { capabilities = capabilities, on_attach = on_attach })
            end
            -- C/C++
            vim.lsp.config('clangd', {
                capabilities = capabilities,
                on_attach = function(client, bufnr)
                    on_attach(client, bufnr)
                    client.server_capabilities.documentFormattingProvider = false
                end,
                cmd = {
                    "clangd",
                    "--background-index",
                    "--pretty",
                    "--header-insertion=never",
                    "--clang-tidy",
                },
                init_options = {
                    CompileCommands = {
                        search_dir = "",
                        use_cxx_flags = true,
                    },
                    ClangCommandLine = {
                        "-I/usr/local/include",
                        "-std=c++2b",
                        "-Wall",
                        "-Wextra",
                    },
                },
            })
            vim.lsp.config("gopls", { settings = { gopls = { staticcheck = true } } })
            -- Prefer the server built for the active Rust toolchain.
            local rust_cmd
            if vim.fn.executable("rustup") == 1 then
                rust_cmd = function(dispatchers, config)
                    local cwd = config.root_dir or vim.fn.getcwd()
                    local result = vim.system({ "rustup", "which", "rust-analyzer" }, { cwd = cwd, text = true }):wait(2000)
                    local binary = result.code == 0 and vim.trim(result.stdout) or "rust-analyzer"
                    return vim.lsp.rpc.start({ binary }, dispatchers, { cwd = cwd })
                end
            end
            vim.lsp.config("rust_analyzer", {
                cmd = rust_cmd,
                settings = { ["rust-analyzer"] = { check = { command = "clippy" } } },
            })
            vim.lsp.config("ts_ls", {
                filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
                init_options = {
                    plugins = { {
                        name = "@vue/typescript-plugin",
                        location = vim.fn.stdpath("data") .. "/mason/packages/vue-language-server/node_modules/@vue/language-server",
                        languages = { "vue" },
                    } },
                },
            })
            vim.lsp.config("cssls", { filetypes = { "css", "scss", "less" } })
            vim.lsp.config("eslint", { filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" } })
            require("mason-lspconfig").setup({ ensure_installed = servers, automatic_enable = false })
            vim.lsp.enable(servers)
        end,
    },
}
