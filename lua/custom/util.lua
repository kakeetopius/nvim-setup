-- Utility module
local M = {}

M.file_exists = function(path)
    local stat = vim.uv.fs_stat(path)
    return stat ~= nil and stat.type == "file"
end

return M
