local formatters = {
    lua = { "stylua" },
    python = { "isort", "black" },
    go = { "gofmt" },
    rust = { "rustfmt" },
    java = { "google-java-format" },
    cmake = { "cmake_format" },
    sql = { "sqruff" },
    sh = { "shfmt" },
    bash = { "shfmt" },
}
for _, ft in ipairs({ "c", "cpp", "objc", "objcpp", "cuda" }) do
    formatters[ft] = { "clang-format" }
end
for _, ft in ipairs({
    "javascript", "javascriptreact", "typescript", "typescriptreact", "vue",
    "html", "css", "scss", "less", "json", "jsonc", "yaml", "markdown", "graphql",
}) do
    formatters[ft] = { "prettier" }
end

local function format()
    require("conform").format({ async = true, timeout_ms = 5000 })
end

return {
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        dependencies = { "mason-org/mason.nvim" },
        opts = {
            ensure_installed = {
                "black", "isort", "prettier", "stylua", "clang-format", "cmakelang",
                "google-java-format", "checkstyle", "shfmt", "shellcheck", "sqruff",
                "checkmake", "markdownlint-cli2",
            },
            integrations = { ["mason-null-ls"] = false, ["mason-nvim-dap"] = false, ["mason-lspconfig"] = false },
        },
    },
    {
        "stevearc/conform.nvim",
        cmd = "ConformInfo",
        keys = {
            { "<leader>f", format, desc = "Format file" },
            { "<leader>gf", format, desc = "Format file" },
        },
        opts = {
            formatters_by_ft = formatters,
            formatters = { isort = { prepend_args = { "--profile", "black" } } },
        },
    },
    {
        "mfussenegger/nvim-lint",
        event = { "BufReadPost", "BufNewFile" },
        config = function()
            local lint = require("lint")
            lint.linters_by_ft = {
                java = { "checkstyle" },
                markdown = { "markdownlint-cli2" },
                make = { "checkmake" },
                cmake = { "cmake_lint" },
                sql = { "sqruff" },
            }
            vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost" }, {
                group = vim.api.nvim_create_augroup("FileLint", { clear = true }),
                callback = function(ev)
                    if vim.bo[ev.buf].buftype == "" and vim.fn.filereadable(ev.file) == 1 then
                        lint.try_lint(nil, { cwd = vim.fs.dirname(vim.api.nvim_buf_get_name(ev.buf)) })
                    end
                end,
            })
        end,
    },
}
