-- noice.lua used for ui elements

return {
    {
        "folke/noice.nvim",
        event = "VeryLazy",
        opts = {
            cmdline = {
                enabled = true,
                view = "cmdline",
            },
            messages = {
                enabled = true,
            },
            popupmenu = { enabled = true },
            notify = { enabled = false, view = "notify" },
            lsp = {
                progress = { enabled = true },
                hover = { enabled = true },
                signature = { enabled = false },
                message = { enabled = false },
            },
            health = { checker = true },
            presets = {
                command_palette = true,
                bottom_search = true,
                long_message_to_split = true, -- long messages will be sent to a split
            },
        },

        dependencies = {
            "MunifTanjim/nui.nvim",
        },
    },
}
