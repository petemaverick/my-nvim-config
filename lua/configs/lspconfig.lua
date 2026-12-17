require("nvchad.configs.lspconfig").defaults()

-- Advertise workspace/willRenameFiles etc. so renaming/moving a file in nvim-tree
-- makes the server rewrite imports. Only the `workspace` key is merged, so
-- nvchad's completion capabilities are left untouched.
local ok, lfo = pcall(require, "lsp-file-operations")
if ok then
  vim.lsp.config("*", { capabilities = { workspace = lfo.default_capabilities().workspace } })
end

local servers = { "html", "cssls", "pyright", "ts_ls", "gopls", "clangd", "rust_analyzer" }

for _, server in ipairs(servers) do
  vim.lsp.config(server, {})
  vim.lsp.enable(server)
end

vim.diagnostic.config {
  virtual_text = true,
  signs = true,
  underline = true,
  update_in_insert = false,
}

-- IDE keymaps (peek def/impl/usages, hierarchy, refactor). Must come after defaults().
require("configs.lsp_keymaps").setup()
