-- Renaming / moving a file in nvim-tree asks the LSP to update imports.
-- The workspace.fileOperations capability is advertised in configs/lspconfig.lua,
-- which `require`s this module (lazy.nvim loads the plugin on first require).
return {
  "antosha417/nvim-lsp-file-operations",
  dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-tree.lua" },
  lazy = true,
  config = function()
    require("lsp-file-operations").setup()
  end,
}
