-- Name the leader groups so the which-key popup reads like a menu.
return {
  "folke/which-key.nvim",
  opts = {
    spec = {
      { "<leader>c", group = "code / hierarchy" },
      { "<leader>f", group = "find" },
      { "<leader>g", group = "git" },
      { "<leader>r", group = "refactor" },
      { "<leader>w", group = "workspace" },
    },
  },
}
