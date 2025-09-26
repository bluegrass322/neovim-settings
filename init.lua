local config_files = vim.fn.globpath(vim.o.runtimepath, "lua/config/*.lua", true, true)

for _, file_path in ipairs(config_files) do
  local module_name = "config." .. vim.fn.fnamemodify(file_path, ":t:r")
  local ok, err = pcall(require, module_name)

  if not ok then
    vim.notify("Error loading" .. module_string .. ":\n" .. err, vim.log.levels.ERROR)
  end
end

-- Prepend mise shims to PATH
vim.env.PATH = vim.env.HOME .. "/.local/share/mise/shims:" .. vim.env.PATH

