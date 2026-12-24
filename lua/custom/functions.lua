local augroup = vim.api.nvim_create_augroup("CustomAutocmds", { clear = true })
local exec = require("custom.exec")

-- Enable undo tree
vim.cmd.packadd("nvim.undotree")

-- Show diagnostics on cursor hold
vim.api.nvim_create_autocmd("CursorHold", {
    group = augroup,
    callback = function()
        vim.diagnostic.open_float(nil, {
            focusable = false,
            close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
            border = "rounded",
            source = "always",
            prefix = "",
            scope = "cursor",
        })
    end,
})

-- Make nvim recognise some files as shell
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
    group = augroup,
    pattern = { ".bashrc", ".bash_profile", ".zshrc", ".zprofile", ".profile" },
    callback = function(args) vim.bo[args.buf].filetype = "sh" end,
})

-- Auto format before saving file
vim.api.nvim_create_autocmd("BufWritePre", {
    group = augroup,
    pattern = "*",
    callback = function()
        local conform = require("conform")
        -- Shared formatting options
        local format_opts = {
            lsp_fallback = true,
            async = false,
            timeout_ms = 2000,
        }
        conform.format(format_opts)
    end,
})

-- Enable inlay hints when LSP attaches
vim.api.nvim_create_autocmd("LspAttach", {
    group = augroup,
    callback = function() vim.lsp.inlay_hint.enable() end,
})

-- Open Troubles Quickfix when the qf list opens
vim.api.nvim_create_autocmd("BufRead", {
    group = augroup,
    callback = function(args)
        if vim.bo[args.buf].buftype == "quickfix" then
            vim.schedule(function()
                vim.cmd.cclose()
                vim.cmd.Trouble("qflist open")
            end)
        end
    end,
})

-- Highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
    group = augroup,
    desc = "Highlight on Yank",
    callback = function()
        vim.hl.hl_op({
            higroup = "Visual",
            timeout = 300,
        })
    end,
})

-- Start treesitter for all filetypes that have a parser installed
vim.api.nvim_create_autocmd("FileType", {
    group = augroup,
    callback = function(args) pcall(vim.treesitter.start, args.buf) end,
})

-- Open help in a vertical split when using the :help command
vim.api.nvim_create_autocmd("BufWinEnter", {
    group = augroup,
    callback = function(args)
        if vim.bo[args.buf].filetype ~= "help" then return end

        vim.cmd.wincmd("L")
    end,
})

-- Enable virtual text for diagnostics
vim.diagnostic.config({
    virtual_text = true,
})

-- Command to get lsp info
vim.api.nvim_create_user_command("LspInfo", function() vim.cmd.checkhealth("vim.lsp") end, {
    desc = "Show LSP Information",
})

-- Executes a script in a buffer and displays output in a floating window
vim.api.nvim_create_user_command("BufferRun", function(opts)
    local ft = vim.bo.filetype
    local runner = exec.script_runners()[ft]

    if not runner then
        vim.notify("No runner configured for filetype: " .. ft, vim.log.levels.WARN)
        return
    end

    -- get code from the current buffer and join each line with \n
    local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
    runner.script = table.concat(lines, "\n")

    runner.after = runner.after or {}
    if opts.fargs ~= nil then vim.list_extend(runner.after, opts.fargs) end

    exec.run_script(runner)
end, { desc = "Run buffer.", nargs = "*" })

-- Executes a script in a buffer in a terminal
vim.api.nvim_create_user_command("BufferRunTerm", function(opts)
    local ft = vim.bo.filetype
    local runner = exec.script_runners()[ft]

    if not runner then
        vim.notify("No runner configured for filetype: " .. ft, vim.log.levels.WARN)
        return
    end

    -- get code from the current buffer and join each line with \n
    local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
    runner.script = table.concat(lines, "\n")

    runner.after = runner.after or {}
    if opts.fargs ~= nil then vim.list_extend(runner.after, opts.fargs) end

    exec.run_script_term(runner)
end, { desc = "Run buffer in a terminal", nargs = "*" })

-- Runs a project and displays output in a floating window
vim.api.nvim_create_user_command("RunProject", function(opts)
    local ft = vim.bo.filetype
    local cmd = exec.project_runners()[ft]

    if not cmd then
        vim.notify("No project runner configured for filetype: " .. ft, vim.log.levels.WARN)
        return
    end

    if opts.fargs ~= nil then vim.list_extend(cmd, opts.fargs) end

    exec.run_cmd(cmd)
end, { desc = "Run the current project.", nargs = "*" })

-- Runs a project in a terminal
vim.api.nvim_create_user_command("RunProjectTerm", function(opts)
    local ft = vim.bo.filetype
    local cmd = exec.project_runners()[ft]

    if not cmd then
        vim.notify("No project runner configured for filetype: " .. ft, vim.log.levels.WARN)
        return
    end

    if opts.fargs ~= nil then vim.list_extend(cmd, opts.fargs) end

    exec.run_cmd_term(cmd)
end, { desc = "Run the current project in a terminal", nargs = "*" })
