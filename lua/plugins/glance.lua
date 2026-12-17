-- Peek definitions / implementations / references / type definitions in a
-- floating popup (IntelliJ "Show Usages" / "Quick Definition" style).
return {
  "dnlhc/glance.nvim",
  cmd = "Glance",
  opts = function()
    local actions = require("glance").actions
    return {
      height = 18,
      zindex = 45,
      detached = function(winid)
        return vim.api.nvim_win_get_width(winid) < 100
      end,
      preview_win_opts = { cursorline = true, number = true, wrap = false },
      list = { position = "right", width = 0.33 },
      theme = { enable = true, mode = "auto" },
      mappings = {
        list = {
          ["j"] = actions.next,
          ["k"] = actions.previous,
          ["<Down>"] = actions.next,
          ["<Up>"] = actions.previous,
          ["<CR>"] = actions.jump, -- jump and close the popup
          ["o"] = actions.jump,
          ["<C-v>"] = actions.jump_vsplit,
          ["<C-x>"] = actions.jump_split,
          ["<C-t>"] = actions.jump_tab,
          ["<Tab>"] = actions.enter_win "preview", -- edit in the preview pane
          ["q"] = actions.close,
          ["<Esc>"] = actions.close,
          ["<C-q>"] = actions.quickfix, -- escape hatch: dump into quickfix
        },
        preview = {
          ["q"] = actions.close,
          ["<Tab>"] = actions.enter_win "list",
        },
      },
      hooks = {
        -- A single definition / implementation: just go there, no popup.
        -- References always open the popup (the only hit is often the symbol itself).
        before_open = function(results, open, jump, method)
          if #results == 1 and method ~= "references" then
            jump(results[1])
          else
            open(results)
          end
        end,
      },
    }
  end,
}
