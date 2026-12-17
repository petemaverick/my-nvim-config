-- Call hierarchy as an expandable tree inside Telescope (IntelliJ Ctrl+Alt+H).
-- The plugin only registers its Telescope extension when loaded, so the keys
-- live here: lazy.nvim loads it on first press.
local function calls(kind)
  return function()
    require("telescope").extensions.hierarchy[kind]()
  end
end

return {
  "jmacadie/telescope-hierarchy.nvim",
  dependencies = { "nvim-telescope/telescope.nvim" },
  lazy = true,
  keys = {
    { "<leader>ci", calls "incoming_calls", desc = "Call hierarchy: incoming (who calls this)" },
    { "<leader>co", calls "outgoing_calls", desc = "Call hierarchy: outgoing (what this calls)" },
  },
  config = function()
    require("telescope").load_extension "hierarchy"
  end,
}
