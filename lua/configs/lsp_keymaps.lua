-- IDE-style LSP keymaps.
--
-- Buffer-local keys MUST be set in an LspAttach autocmd that is registered AFTER
-- nvchad's (which binds `gd`, `gD`, `<leader>D`, `<leader>ra` buffer-locally);
-- a global map in mappings.lua would be shadowed. Call M.setup() after
-- require("nvchad.configs.lspconfig").defaults().
local M = {}

local function glance(method)
  return function()
    require("glance").open(method)
  end
end

function M.setup()
  -- Neovim 0.11+ ships grr/gri/gra/grn/grt/grx, which make a bare `gr` wait for
  -- a second key. They all duplicate what we bind below, so drop them.
  for _, lhs in ipairs { "grr", "gri", "grn", "gra", "grt", "grx" } do
    pcall(vim.keymap.del, "n", lhs)
  end
  pcall(vim.keymap.del, "x", "gra")

  -- Project-wide symbol search (IntelliJ Ctrl+Alt+Shift+N): live LSP query.
  vim.keymap.set("n", "<leader>fS", function()
    require("telescope.builtin").lsp_dynamic_workspace_symbols()
  end, { desc = "Find symbol in project" })

  vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("IdeLspKeymaps", { clear = true }),
    callback = function(args)
      local bufnr = args.buf
      local function map(mode, lhs, rhs, desc, extra)
        vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("force", { buffer = bufnr, desc = desc }, extra or {}))
      end

      -- Navigation: floating peek; single hit jumps straight there; <CR> jumps + closes
      map("n", "gd", glance "definitions", "Go to definition (peek)")
      map("n", "gI", glance "implementations", "Go to implementation (peek)")
      map("n", "gr", glance "references", "Find usages (peek)")
      map("n", "gy", glance "type_definitions", "Go to type definition (peek)")
      map("n", "<leader>D", glance "type_definitions", "Go to type definition (peek)")

      -- Hierarchy (call hierarchy keys live in plugins/telescope-hierarchy.lua)
      map("n", "<leader>ct", function()
        require("configs.type_hierarchy").open()
      end, "Type hierarchy (supertypes / subtypes)")

      -- Refactoring: live-preview rename (shift+F6), code actions (alt+enter)
      local function rename()
        -- inc-rename reports any leftover v:errmsg as a preview-function crash.
        -- nvim-tree's `silent! autocmd! FileExplorer *` leaves an E216 there, so
        -- clear it or every rename ends with a bogus error popup.
        vim.v.errmsg = ""
        return ":IncRename " .. vim.fn.expand "<cword>"
      end
      map("n", "<leader>ra", rename, "Rename symbol (live preview)", { expr = true })
      map("n", "<F2>", rename, "Rename symbol (live preview)", { expr = true })
      map({ "n", "x" }, "<leader>ca", function()
        require("actions-preview").code_actions()
      end, "Code actions (with diff preview)")
      map("n", "<leader>ro", function()
        vim.lsp.buf.code_action { context = { only = { "source.organizeImports" }, diagnostics = {} }, apply = true }
      end, "Organize imports")

      -- Quality of life
      map("n", "<leader>cd", vim.diagnostic.open_float, "Show line diagnostics")
      map("n", "<leader>uh", function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = bufnr }, { bufnr = bufnr })
      end, "Toggle inlay hints")
    end,
  })
end

return M
