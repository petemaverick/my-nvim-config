-- Git status / commit / push / rebase UI (IntelliJ Commit + Git tool windows),
-- shown as a floating window.
return {
  "NeogitOrg/neogit",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "sindrets/diffview.nvim",
    "nvim-telescope/telescope.nvim",
  },
  cmd = "Neogit",
  keys = {
    { "<leader>gg", "<cmd>Neogit<cr>", desc = "Git: status / commit (Neogit)" },
    { "<leader>gl", "<cmd>Telescope git_branches<cr>", desc = "Git: branches" },
  },
  opts = {
    kind = "floating",
    graph_style = "unicode",
    integrations = { diffview = true, telescope = true },
  },
}
