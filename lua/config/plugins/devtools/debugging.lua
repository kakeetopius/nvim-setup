return {
    {
        -- The Debug Adapter Protocol Client.
        "mfussenegger/nvim-dap",
    },

    {
        "rcarriga/nvim-dap-ui",
        dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
        opts = {},
        config = function(_, opts)
            local dap = require("dap")
            local dapui = require("dapui")
            dapui.setup(opts)
            dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open({}) end
            dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close({}) end
            dap.listeners.before.event_exited["dapui_config"] = function() dapui.close({}) end
        end,
    },

    -- virtual text for the debugger
    {
        "theHamsta/nvim-dap-virtual-text",
        opts = {},
    },

    -- Language specific debug options/configurations. --
    {
        "leoluz/nvim-dap-go",
        ft = "go",
        dependencies = { "mfussenegger/nvim-dap" },
        config = function() require("dap-go").setup() end,
    },

    {
        "mfussenegger/nvim-dap-python",
        dependencies = { "mfussenegger/nvim-dap" },
        ft = "python",
        config = function()
            -- path to debugpy's venv python3 executable installed by mason
            local debugpy =
                vim.fs.joinpath(vim.fn.stdpath("data"), "mason", "packages", "debugpy", "venv", "bin", "python3")

            require("dap-python").setup(debugpy)
        end,
    },

    {
        "julianolf/nvim-dap-lldb",
        dependencies = { "mfussenegger/nvim-dap" },
        config = function() require("dap-lldb").setup() end,
    },

    {
        "suketa/nvim-dap-ruby",
        dependencies = { "mfussenegger/nvim-dap" },
        config = function() require("dap-ruby").setup() end,
        ft = "ruby",
    },
}
