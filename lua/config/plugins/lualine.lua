--lualine.nvim — a fast and highly customizable statusline plugin that shows useful information like the current mode,
--file name, git branch, diagnostics, and more
return {
    {
        "nvim-lualine/lualine.nvim",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        opts = {
            sections = {
                lualine_a = { "mode" },
                lualine_b = { "branch", "diagnostics", "diff" },
                lualine_c = {
                    {
                        function()
                            local reg = vim.fn.reg_recording()
                            if reg ~= "" then return "recording @" .. reg end
                            return ""
                        end,
                    },
                },
                lualine_x = { "filetype" },
                lualine_y = { "progress" }, -- Shows scroll percentage like 33%
                lualine_z = { "location" },
            },
        },
    },
}
