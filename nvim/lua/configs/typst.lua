local M = {}

function M.root(path)
  path = vim.fs.normalize(vim.fn.fnamemodify(path, ":p"))
  local workspace_root = vim.fs.root(path, ".typst-root")
  if workspace_root then
    return workspace_root
  end

  local project_root = vim.fs.root(path, function(name, dir)
    if name == "typst.toml" then
      return true
    end
    if name ~= ".git" then
      return false
    end
    local git_path = vim.fs.joinpath(dir, name)
    local stat = vim.uv.fs_stat(git_path)
    return stat ~= nil and (stat.type == "file" or vim.uv.fs_stat(vim.fs.joinpath(git_path, "HEAD")) ~= nil)
  end)
  return project_root or vim.fs.dirname(path)
end

return M
