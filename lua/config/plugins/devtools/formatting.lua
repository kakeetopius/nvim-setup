-- Conform plugin used to configure the formatters
-- for different plugins.

return {
    "stevearc/conform.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
        -- Formatter configuration by file type
        formatters_by_ft = require("custom.tools").formatters_by_ft,
    },
}
