local M = {}

---@param cmd string[]
---@param args string[]
---@param stdin string?
M.run_cmd = function(cmd, args, stdin)
    if #args > 0 then vim.list_extend(cmd, args) end
    vim.system(cmd, { stdin = stdin or nil, text = true }, function(obj)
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
                title = "Command output",
                bo = {
                    readonly = true,
                    modifiable = false,
                },
            })
        end)
    end)
end

---@return string[]
M.python_cmd = function()
    local interpreter = "python"
    local venv_interpreter = ".venv/bin/python"

    if M.file_exists(venv_interpreter) then interpreter = venv_interpreter end

    return { interpreter, "-" }
end

M.file_exists = function(path)
    local stat = vim.uv.fs_stat(path)
    return stat ~= nil and stat.type == "file"
end

return M
