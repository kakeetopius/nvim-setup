-- KEYMAP TABLE Format:
-- { mode, lhs, rhs, description }

local mappings = {
    -- INSERT MODE NAVIGATION
    { "i", "<C-b>", "<ESC>I", "move beginning of line" },
    { "i", "<C-e>", "<ESC>A", "move end of line" },
    { "i", "<C-h>", "<Left>", "move left" },
    { "i", "<C-l>", "<Right>", "move right" },
    { "i", "<C-j>", "<Down>", "move down" },
    { "i", "<C-k>", "<Up>", "move up" },

    -- TMUX HOME / END FIX (Tmux sends some weird stuff when the Home key or End key is pressed. The following fixes it)
    { "n", "<Find>", "^", "" },
    { "n", "<Select>", "$", "" },
    { "i", "<Find>", "<C-o>^", "" },
    { "i", "<Select>", "<C-o>$", "" },
    { "v", "<Find>", "^", "" },
    { "v", "<Select>", "$", "" },

    -- LSP
    { { "n", "v" }, "<leader>caa", vim.lsp.buf.code_action, "Show available code actions" },
    { "n", "<leader>rn", vim.lsp.buf.rename, "Smart rename variable" },
    { "n", "K", vim.lsp.buf.hover, "Show documentation for what is under cursor" },
    { "n", "<leader>li", ":checkhealth vim.lsp<CR>", "Show LSP Information" },

    -- FILE EXPLORER
    { "n", "<leader>e", "<cmd>Neotree left toggle<CR>", "Toogle File Explorer" },
    { "n", "<M-f>", "<cmd>Neotree float <CR>", "Open NeoTree Float" },

    -- SPLITS / TERMINAL / RUN
    { "n", "<leader>vv", "<cmd>vsplit<CR>", "Vertically Split Screen" },
    { "n", "<leader>hh", "<cmd>split<CR>", "Horizontally Split Screen" },
    { "n", "<leader>tn", "<cmd>terminal<CR>", "Open new terminal" },
    { { "n", "v" }, "<leader>nh", "<cmd>nohlsearch<CR>", "Remove highlight for search" },
    { "t", "<C-Space>", [[<C-\><C-n>]], "Go to normal mode from terminal mode" },

    -- BUFFER MANAGEMENT (barbar)
    { "n", "<A-j>", "<Cmd>BufferPrevious<CR>", "Go to Previous Buffer" },
    { "n", "<A-k>", "<Cmd>BufferNext<CR>", "Go to Next Buffer" },
    { "n", "<A-<>", "<Cmd>BufferMovePrevious<CR>", "Move the Buffer to the left." },
    { "n", "<A->>", "<Cmd>BufferMoveNext<CR>", "Move the Buffer to the right" },
    { "n", "<M-1>", "<Cmd>BufferGoto 1<CR>", "Go to Buffer 1" },
    { "n", "<M-2>", "<Cmd>BufferGoto 2<CR>", "Go to Buffer 2" },
    { "n", "<M-3>", "<Cmd>BufferGoto 3<CR>", "Go to Buffer 3" },
    { "n", "<M-4>", "<Cmd>BufferGoto 4<CR>", "Go to Buffer 4" },
    { "n", "<M-5>", "<Cmd>BufferGoto 5<CR>", "Go to Buffer 5" },
    { "n", "<M-6>", "<Cmd>BufferGoto 6<CR>", "Go to Buffer 6" },
    { "n", "<M-7>", "<Cmd>BufferGoto 7<CR>", "Go to Buffer 7" },
    { "n", "<M-8>", "<Cmd>BufferGoto 8<CR>", "Go to Buffer 8" },
    { "n", "<M-9>", "<Cmd>BufferGoto 9<CR>", "Go to Buffer 9" },
    { "n", "<M-0>", "<Cmd>BufferLast<CR>", "Go to last buffer." },
    { "n", "<A-c>", "<Cmd>BufferClose<CR>", "Close the current buffer" },
    { "n", "<A-q>", "<Cmd>BufferPick<CR>", "Toggle buffer picker" },
    { "n", "<leader>bp", "<Cmd>BufferPin<CR>", "Pin the current buffer" },
    { "n", "<A-p>", "<Cmd>BufferGotoPinned 1<CR>", "Toggle buffer picker" },
    { "n", "<leader>bo", "<Cmd>BufferCloseAllButCurrent<CR>", "Close all buffers but the corrent" },

    -- Window Management
    { "n", "<leader>wl", "<C-w>L", "Move the window far right." },
    { "n", "<leader>wh", "<C-w>H", "Move the window far left." },
    { "n", "<leader>wj", "<C-w>J", "Move the window to bottom." },
    { "n", "<leader>wk", "<C-w>K", "Move the window to top." },
    { "n", "<leader>wc", "<C-w>q", "Close the current window" },
    { "n", "<leader>wo", "<C-w>o", "Close all other windows" },

    -- TAB MANAGEMENT
    { "n", "<Leader>tc", ":tabclose<CR>", "Close tab" },

    -- Session Management
    { "n", "<leader>ar", "<cmd>AutoSession search<CR>", "Session search" },
    { "n", "<leader>as", "<cmd>AutoSession save<CR>", "Save session" },
    { "n", "<leader>aa", "<cmd>AutoSession toggle<CR>", "Toggle session autosave" },

    -- Quickfix list (Trouble)
    { "n", "<leader>ql", "<cmd>Trouble loclist toggle<cr>", "Location List (Trouble)" },
    { "n", "<leader>qq", "<cmd>Trouble qflist toggle<cr>", "Quickfix List (Trouble)" },
    { "n", "]q", "<cmd>cnext<CR>", "go to next item in quickfix list" },
    { "n", "[q", "<cmd>cprev<CR>", "go to previous item in quickfix list" },

    -- TODO COMMENTS
    { "n", "]c", function() require("todo-comments").jump_next() end, "Next todo comment" },
    { "n", "[c", function() require("todo-comments").jump_prev() end, "Previous todo comment" },

    --GIT
    { "n", "<leader>gU", "<cmd>Gitsigns blame<CR>", "Open Git blame window" },

    --COPILOT
    -- from copilot.lua
    { "n", "<leader>ct", "<cmd>Copilot toggle<CR>", "Toggle Copilot suggestions" },
    -- From CopilotChat.nvim
    { { "n", "v" }, "<leader>cc", "<cmd>CopilotChatToggle<CR>", "Toggle Copilot chat window" },
    { "n", "<leader>cr", "<cmd>CopilotChatReset<CR>", "Reset Copilot chat window" },
    { { "n", "v" }, "<leader>cm", "<cmd>CopilotChatModels<CR>", "View or select available Copilot models" },
    { { "n", "v" }, "<leader>cp", "<cmd>CopilotChatPrompts<CR>", "View or select available Copilot prompt templates" },
    { { "n", "v" }, "<leader>cs", "<cmd>CopilotChatStop<CR>", "Stop current output" },

    --- Quarto
    { "n", "<leader>qp", "<cmd>QuartoPreview<cr>", "Quarto Preview." },
    { "n", "<leader>qc", "<cmd>QuartoClosePreview<cr>", "Quarto Close Preview." },
    { "n", "<leader>qa", "<cmd>QuartoActivate<cr>", "Quarto Activate." },

    -- Flash
    { { "n", "x", "o" }, "<m-s>", function() require("flash").jump() end, desc = "Flash" },
    { { "n", "x", "o" }, "S", function() require("flash").treesitter() end, desc = "Flash Treesitter" },

    -- MARK MANAGEMENT
    { "n", "<leader>dM", ":delmarks a-z<CR>", "Clear local marks" },
    {
        "n",
        "<leader>dm",
        function()
            vim.ui.input({ prompt = "Enter mark: " }, function(input)
                if input == "" then
                    vim.notify("No mark provided", vim.log.levels.INFO)
                    return
                end
                local bufno = vim.api.nvim_get_current_buf()
                vim.api.nvim_buf_set_mark(bufno, input, 0, 0, {})
            end)
        end,
        "Delete a mark.",
    },

    {
        "n",
        "<leader>nd",
        function() require("snacks").notifier.hide() end,
        "Dismiss notifications",
    },

    -- Formatting
    {
        { "n", "v" },
        "<leader>fp",
        function() require("conform").format(require("custom.tools").format_opts) end,
        "Format file or range (in visual mode)",
    },

    -- DEBUGGING (DAP)
    -- stylua:ignore
    { "n", "<leader>dr", function() require("dap").continue() end, "Run/Continue to next breakpoint" },
    { "n", "<leader>dc", function() require("dap").run_to_cursor() end, "Run to Cursor" },
    { "n", "<leader>do", function() require("dap").step_over() end, "Step Over" },
    { "n", "<leader>di", function() require("dap").step_into() end, "Step Into" },
    { "n", "<leader>dO", function() require("dap").step_out() end, "Step Out" },
    { "n", "<leader>dj", function() require("dap").up() end, "Down the Call Stack" },
    { "n", "<leader>dk", function() require("dap").down() end, "Up the Call Stack" },
    { "n", "<leader>db", function() require("dap").toggle_breakpoint() end, "Toggle Breakpoint" },
    { "n", "<leader>dB", function() require("dap").set_breakpoint() end, "Set Breakpoint" },
    { "n", "<leader>dd", function() require("dap").clear_breakpoints() end, "Clear Breakpoints" },
    { "n", "<leader>dt", function() require("dap").terminate() end, "Terminate" },
    { "n", "<leader>dR", function() require("dap").repl.toggle() end, "Toggle REPL" },
    { "n", "<Leader>dl", function() require("dap").run_last() end, "Run Last" },
    { { "n", "v" }, "<Leader>dh", function() require("dap.ui.widgets").hover() end, "Hover widgets" },
    { { "n", "v" }, "<Leader>dp", function() require("dap.ui.widgets").preview() end, "Preview widgets" },
    {
        "n",
        "<Leader>df",
        function()
            local widgets = require("dap.ui.widgets")
            widgets.centered_float(widgets.frames)
        end,
        "Debug frames shown in floating window",
    },
    {
        "n",
        "<Leader>ds",
        function()
            local widgets = require("dap.ui.widgets")
            widgets.centered_float(widgets.scopes)
        end,
        "Debug scopes shown in floating window",
    },
    { "n", "<leader>du", function() require("dapui").toggle({}) end, "Dap UI" },
    { { "n", "x" }, "<leader>de", function() require("dapui").eval() end, "Eval" },

    --- Script/Project Execution
    {
        "n",
        "<leader>rr",
        function()
            local data = require("custom.data")
            data.lastRunCmd = "BufferRun"
            vim.cmd.BufferRun()
        end,
        "Run current buffer.",
    },
    {
        "n",
        "<leader>rp",
        function()
            vim.ui.input({ prompt = "Enter args: " }, function(input)
                local data = require("custom.data")
                local cmd = "RunProject " .. (input or "")
                data.lastRunCmd = cmd
                vim.cmd(cmd)
            end)
        end,
        "Run current project with arguments.",
    },
    {
        "n",
        "<leader>ra",
        function()
            vim.ui.input({ prompt = "Enter args: " }, function(input)
                local data = require("custom.data")
                local cmd = "BufferRun " .. (input or "")
                data.lastRunCmd = cmd
                vim.cmd(cmd)
            end)
        end,
        "Run current buffer with arguments.",
    },
    {
        "n",
        "<leader>rt",
        function()
            vim.ui.input({ prompt = "Enter args: " }, function(input)
                local data = require("custom.data")
                local cmd = "BufferRunTerm " .. (input or "")
                data.lastRunCmd = cmd
                vim.cmd(cmd)
            end)
        end,
        "Run current buffer in a terminal with arguments.",
    },
    {
        "n",
        "<leader>rP",
        function()
            vim.ui.input({ prompt = "Enter args: " }, function(input)
                local data = require("custom.data")
                local cmd = "RunProjectTerm " .. (input or "")
                data.lastRunCmd = cmd
                vim.cmd(cmd)
            end)
        end,
        "Run current project in a terminal with arguments.",
    },
    {
        "n",
        "<leader>rl",
        function()
            local data = require("custom.data")

            if data.lastRunCmd == nil then
                vim.notify("No previous run command available", vim.log.levels.INFO)
                return
            end
            vim.cmd(data.lastRunCmd)
        end,
        "Execute the previous run command",
    },

    -- make / rake
    {
        "n",
        "<leader>mm",
        function()
            vim.ui.input({ prompt = "Enter make target: " }, function(target)
                local data = require("custom.data")
                if target ~= "" then
                    data.lastMakeTarget = target
                    vim.cmd.make(target)
                else
                    vim.cmd.make()
                end
            end)
        end,
        "Run Make",
    },
    {
        "n",
        "<leader>mp",
        function()
            local target = require("custom.data").lastMakeTarget
            if target == nil then
                vim.cmd.make()
            else
                vim.cmd.make(target)
            end
        end,
        "Run make with previous target",
    },

    -- OTHERS (MISC)
    {
        "n",
        "<leader>ft",
        function() vim.notify('filetype is "' .. vim.bo.filetype .. '"') end,
        "Get the current buffer filetype",
    },
    { "n", "<leader>uu", function() vim.cmd.Undotree() end, "Toggle Undo Tree UI." },
    { "n", "<leader>nr", function() vim.cmd.restart() end, "Restart Neovim" },
    { "n", "<leader>nc", function() vim.cmd.connect() end, "Connect to a remote neovim" },
    { "n", "<leader>o", "<cmd>Outline<CR>", "Toggle Outline" },
}
--
for _, map_def in ipairs(mappings) do
    local mode, lhs, rhs, desc = map_def[1], map_def[2], map_def[3], map_def[4]
    local opts = { desc = desc or "", noremap = true, silent = true }

    vim.keymap.set(mode, lhs, rhs, opts)
end
