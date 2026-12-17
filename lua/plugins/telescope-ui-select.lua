-- Routes every vim.ui.select (refactor menu, LSP code-action fallbacks, ...)
-- into a floating Telescope dropdown instead of a cmdline list.
return {
  "nvim-telescope/telescope-ui-select.nvim",
  dependencies = { "nvim-telescope/telescope.nvim" },
  event = "VeryLazy",
  config = function()
    require("telescope").load_extension "ui-select"
  end,
}
