-- Code actions (IntelliJ Alt+Enter) in a floating Telescope picker with a
-- diff preview of what each action would change.
return {
  "aznhe21/actions-preview.nvim",
  dependencies = { "nvim-telescope/telescope.nvim" },
  lazy = true,
  opts = {
    backend = { "telescope" },
    telescope = {
      sorting_strategy = "ascending",
      layout_strategy = "vertical",
      layout_config = { width = 0.7, height = 0.8, prompt_position = "top", preview_cutoff = 20, preview_height = 0.6 },
    },
  },
}
