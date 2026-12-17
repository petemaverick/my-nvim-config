-- Diffs, per-file / per-branch history, and the 3-way merge-conflict tool.
return {
  "sindrets/diffview.nvim",
  dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons" },
  cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory", "DiffviewToggleFiles", "DiffviewFocusFiles" },
  keys = {
    {
      "<leader>gD",
      function()
        if next(require("diffview.lib").views) == nil then
          vim.cmd "DiffviewOpen"
        else
          vim.cmd "DiffviewClose"
        end
      end,
      desc = "Git: toggle diff view (working tree)",
    },
    { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "Git: history of this file" },
    { "<leader>gh", ":DiffviewFileHistory<cr>", mode = "x", desc = "Git: history of selection" },
    { "<leader>gH", "<cmd>DiffviewFileHistory<cr>", desc = "Git: history of repo" },
  },
  opts = {
    enhanced_diff_hl = true,
    view = { merge_tool = { layout = "diff3_mixed" } },
  },
}
