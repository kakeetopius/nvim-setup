--Comment.nvim — allows to easily comment or uncomment lines of code using simple keybindings.
--It automatically detects the correct comment syntax for each language,

return {
    {
        "numToStr/Comment.nvim",
        opts = {
            toggler = {
                line = "<leader>/",
            },
            opleader = {
                line = "<leader>/",
            },
        },
    },

    -- For higlighting of TODO commonets and the like.
    {
        "folke/todo-comments.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        opts = {},
    },
}
