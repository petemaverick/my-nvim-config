-- Type hierarchy popup: supertypes and subtypes of the symbol under the cursor
-- in ONE floating Telescope picker with a file preview. Enter jumps and closes.
--
-- Why not vim.lsp.buf.typehierarchy()? It dumps results into the quickfix list,
-- i.e. the "separate window I have to close by hand" this config is escaping.
-- Servers without typeHierarchy support fall back to Glance implementations.
local M = {}

local SymbolKind = vim.lsp.protocol.SymbolKind

---Ask the server for both directions and hand back one flat list.
---@param client vim.lsp.Client
---@param bufnr integer
---@param item table TypeHierarchyItem returned by prepareTypeHierarchy
---@param cb fun(entries: {dir: string, item: table}[])
local function fetch_both(client, bufnr, item, cb)
  local entries, pending = {}, 2
  for _, dir in ipairs { "supertypes", "subtypes" } do
    client:request("typeHierarchy/" .. dir, { item = item }, function(_, result)
      for _, it in ipairs(result or {}) do
        entries[#entries + 1] = { dir = dir, item = it }
      end
      pending = pending - 1
      if pending == 0 then
        cb(entries)
      end
    end, bufnr)
  end
end

local function show(root, entries)
  local pickers = require "telescope.pickers"
  local finders = require "telescope.finders"
  local conf = require("telescope.config").values

  table.sort(entries, function(a, b)
    if a.dir ~= b.dir then
      return a.dir == "supertypes" -- bases first, then derived
    end
    return a.item.name < b.item.name
  end)

  pickers
    .new({}, {
      prompt_title = ("Type hierarchy of %s  (▲ base  ▼ derived)"):format(root.name),
      finder = finders.new_table {
        results = entries,
        entry_maker = function(e)
          local it = e.item
          local range = it.selectionRange or it.range
          local filename = vim.uri_to_fname(it.uri)
          return {
            value = it,
            display = ("%s %s  [%s]  %s"):format(
              e.dir == "supertypes" and "▲" or "▼",
              it.name,
              SymbolKind[it.kind] or "?",
              vim.fn.fnamemodify(filename, ":~:.")
            ),
            ordinal = it.name .. " " .. filename,
            filename = filename,
            lnum = range.start.line + 1,
            col = range.start.character + 1,
          }
        end,
      },
      sorter = conf.generic_sorter {},
      previewer = conf.grep_previewer {},
    })
    :find()
end

function M.open()
  local bufnr = vim.api.nvim_get_current_buf()
  local client = vim.lsp.get_clients({ bufnr = bufnr, method = "textDocument/prepareTypeHierarchy" })[1]

  if not client then
    vim.notify("No attached language server supports type hierarchy; showing implementations instead", vim.log.levels.INFO)
    require("glance").open "implementations"
    return
  end

  local params = vim.lsp.util.make_position_params(0, client.offset_encoding)
  client:request("textDocument/prepareTypeHierarchy", params, function(err, items)
    if err or not items or #items == 0 then
      vim.notify("No type hierarchy at cursor (put it on a class / interface / struct name)", vim.log.levels.INFO)
      return
    end
    fetch_both(client, bufnr, items[1], function(entries)
      vim.schedule(function()
        if #entries == 0 then
          vim.notify(items[1].name .. " has no supertypes or subtypes", vim.log.levels.INFO)
          return
        end
        show(items[1], entries)
      end)
    end)
  end, bufnr)
end

return M
