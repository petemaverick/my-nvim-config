require("nvchad.configs.lspconfig").defaults()

-- Advertise workspace/willRenameFiles etc. so renaming/moving a file in nvim-tree
-- makes the server rewrite imports. Only the `workspace` key is merged, so
-- nvchad's completion capabilities are left untouched.
local ok, lfo = pcall(require, "lsp-file-operations")
if ok then
  vim.lsp.config("*", { capabilities = { workspace = lfo.default_capabilities().workspace } })
end

-- pyright only sees packages from the Python it is pointed at. Without this it
-- uses whatever `python` is on PATH, so imports from a project's virtualenv show
-- up as "could not be resolved". Prefer the project's own venv (searching upward
-- from the LSP root, which also covers monorepos with the venv at the repo root),
-- then an activated $VIRTUAL_ENV. Override per session with
-- :LspPyrightSetPythonPath /path/to/venv/bin/python
vim.lsp.config("pyright", {
  before_init = function(_, config)
    local function python_in(venv)
      local py = venv .. "/bin/python"
      return vim.fn.executable(py) == 1 and py or nil
    end

    local py
    local root = config.root_dir or vim.fn.getcwd()
    for _, name in ipairs { ".venv", "venv", "env" } do
      local found = vim.fs.find(name, { path = root, upward = true, type = "directory", limit = 1 })[1]
      py = found and python_in(found)
      if py then
        break
      end
    end
    if not py and vim.env.VIRTUAL_ENV then
      py = python_in(vim.env.VIRTUAL_ENV)
    end

    if py then
      -- Mutate in place: the client captured this table as client.settings
      -- before before_init ran, so assigning a fresh table here would be ignored.
      config.settings = config.settings or {}
      config.settings.python = config.settings.python or {}
      config.settings.python.pythonPath = py
    end
  end,
})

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
