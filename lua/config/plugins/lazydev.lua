-- lazydev.nvim helps when editing config files by dynmically adding paths to plugin source to lua_ls to provide things like autocomplete
return {
    {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
            library = {
                { path = "nvim-lspconfig", file = { "tools.lua" } }, -- load full lsp settings types when editing tools.lua
                { path = "conform.nvim", file = { "tools.lua" } }, -- load conform types also when editing tools.lua
                { path = "snacks.nvim", words = { "Snacks" } }, -- only loads the snacks.nvim plugin code when the global variable Snacks is found
            },
        },
    },
    { -- optional cmp completion source for require statements and module annotations
        "hrsh7th/nvim-cmp",
        opts = function(_, opts)
            opts.sources = opts.sources or {}
            table.insert(opts.sources, {
                name = "lazydev",
                group_index = 0, -- set group index to 0 to skip loading LuaLS completions
            })
        end,
    },
}
