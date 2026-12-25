-- Module to run/execute scripts or commands
local M = {}

---@class ScriptRunner
---@field before string[] command plus arguments before the script content
---@field script string? the script to run
---@field after string[]? arguments after the script content including args for the script
---@field stdin boolean? pass the script via stdin??

---@return table<string, ScriptRunner>
M.script_runners = function()
    return {
        ruby = { before = { "ruby", "-e" }, after = { "--" } },
        lua = { before = { "nvim", "-l", "-" }, stdin = true },
        python = { before = { M.python_cmd(), "-c" } },
        sh = { before = { "bash", "-c" }, after = { "--" } },
        fish = { before = { "fish", "-c" }, after = { "--" } },
    }
end

M.project_runners = function()
    return {
        go = { "go", "run", "./..." },
        rust = { "cargo", "run", "--" },
    }
end

---@param runner ScriptRunner
M.run_script = function(runner)
    local cmd = {}

    vim.list_extend(cmd, runner.before)

    if not runner.stdin then table.insert(cmd, runner.script) end

    if runner.after ~= nil then vim.list_extend(cmd, runner.after) end

    local cmd_opts = {
        text = true, -- Handle stdin and stdout as strings
    }
    if runner.stdin then cmd_opts.stdin = runner.script end -- pass script via stdin

    M.run_cmd(cmd, cmd_opts)
end

--- @param cmd string[] Command to execute
--- @param opts vim.SystemOpts?
M.run_cmd = function(cmd, opts)
    local defaults = { text = true }
    local cmd_opts = defaults

    if opts ~= nil then cmd_opts = vim.tbl_deep_extend("force", defaults, opts) end

    vim.system(cmd, cmd_opts, function(obj)
        vim.schedule(function()
            -- combine stdout and stderr
            local output = (obj.stdout or "") .. (obj.stderr or "")
            if output ~= "" then output = output .. "\n\n" end
            output = output .. "[Process exited with code " .. obj.code .. " ]"

            local snacks = require("snacks")
            snacks.win.new({
                position = "float",
                text = output,
                border = "rounded",
                title = "Output",
                bo = {
                    readonly = true,
                    modifiable = false,
                },
                wo = {
                    wrap = true,
                },
                width = 0.8,
                height = 0.8,
                footer_keys = true,
            })
        end)
    end)
end

---@param runner ScriptRunner
M.run_script_term = function(runner)
    local cmd = {}

    vim.list_extend(cmd, runner.before)

    if not runner.stdin then table.insert(cmd, runner.script) end

    if runner.after ~= nil then vim.list_extend(cmd, runner.after) end

    M.run_cmd_term(cmd)
end

--- @param cmd string[] Command to execute
M.run_cmd_term = function(cmd)
    Snacks.terminal.open(cmd, {
        auto_close = false,
        win = {
            title = "Terminal",
            border = "rounded",
        },
    })
end

---@return string
M.python_cmd = function()
    local interpreter = "python"
    local venv_interpreter = ".venv/bin/python"

    if require("custom.util").file_exists(venv_interpreter) then interpreter = venv_interpreter end

    return interpreter
end

return M
