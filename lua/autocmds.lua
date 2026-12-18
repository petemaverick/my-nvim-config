require "nvchad.autocmds"

-- `nvim <dir>` should treat <dir> as the project: make it the working directory
-- so the file tree (sync_root_with_cwd), Telescope and terminals all start there.
-- Runs at startup, before any plugin looks at the cwd.
local first_arg = vim.fn.argv(0)
if type(first_arg) == "string" and first_arg ~= "" and vim.fn.isdirectory(first_arg) == 1 then
  vim.cmd.cd(vim.fn.fnameescape(first_arg))
end
