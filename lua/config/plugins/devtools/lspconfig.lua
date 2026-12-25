-- nvim-lspconfig plugin is used to configure the
-- different lsp servers.
return {
    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },

        dependencies = {
            "hrsh7th/cmp-nvim-lsp", -- for autocompletion from lsp
            { "antosha417/nvim-lsp-file-operations", config = true },
        },

        config = function()
            local lspconfig = vim.lsp.config
            local tools = require("custom.tools")

            -- configure lsps
            local capabilities = require("cmp_nvim_lsp").default_capabilities()
            lspconfig("*", {
                capabilities = capabilities,
            })

            for lsp, config in pairs(tools.lsp_configs) do
                lspconfig(lsp, config)
            end

            -- enable lsps
            vim.lsp.enable(tools.enabled_lsps)
        end,
    },
}
