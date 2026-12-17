-- Extract function / variable, inline variable / function, and a "Refactor
-- This…" menu (IntelliJ Ctrl+Alt+Shift+T). Treesitter based, so no LSP needed.
-- Extract/inline are operator-style (`expr = true`): press the key, then a motion.
local function r(fn)
  return function()
    return require("refactoring")[fn]()
  end
end

return {
  "ThePrimeagen/refactoring.nvim",
  dependencies = { "nvim-lua/plenary.nvim", "nvim-treesitter/nvim-treesitter" },
  lazy = true,
  keys = {
    { "<leader>re", r "extract_func", mode = { "n", "x" }, expr = true, desc = "Refactor: extract function" },
    { "<leader>rE", r "extract_func_to_file", mode = { "n", "x" }, expr = true, desc = "Refactor: extract function to file" },
    { "<leader>rv", r "extract_var", mode = { "n", "x" }, expr = true, desc = "Refactor: extract variable" },
    { "<leader>ri", r "inline_var", mode = { "n", "x" }, expr = true, desc = "Refactor: inline variable" },
    { "<leader>rI", r "inline_func", mode = { "n", "x" }, expr = true, desc = "Refactor: inline function" },
    { "<leader>rr", r "select_refactor", mode = { "n", "x" }, desc = "Refactor this… (menu)" },
  },
  opts = {},
}
