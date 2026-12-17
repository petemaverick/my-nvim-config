-- File structure (IntelliJ "Structure" tool window). LSP symbols with a
-- treesitter fallback. Sidebar on the right, searchable popup via Telescope.
return {
  "stevearc/aerial.nvim",
  dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
  cmd = { "AerialToggle", "AerialOpen", "AerialNavToggle" },
  keys = {
    { "<leader>o", "<cmd>AerialToggle! right<cr>", desc = "File structure sidebar" },
    {
      "<leader>fs",
      function()
        require("telescope").extensions.aerial.aerial()
      end,
      desc = "File structure (search symbols in file)",
    },
    { "]s", "<cmd>AerialNext<cr>", desc = "Next symbol" },
    { "[s", "<cmd>AerialPrev<cr>", desc = "Prev symbol" },
  },
  opts = {
    backends = { "lsp", "treesitter" },
    layout = { default_direction = "right", min_width = 32, max_width = { 50, 0.25 } },
    attach_mode = "global",
    show_guides = true,
    highlight_on_hover = true,
    highlight_on_jump = 150,
    autojump = false,
    close_on_select = false,
    manage_folds = false, -- nvim-ufo owns folding
    nav = { border = "rounded", preview = true },
  },
  config = function(_, opts)
    require("aerial").setup(opts)
    pcall(require("telescope").load_extension, "aerial")
  end,
}
