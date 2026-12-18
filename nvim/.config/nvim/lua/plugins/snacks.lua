return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      actions = {
        copy_path = function(_, item)
          if item and item.file then
            vim.fn.setreg("+", item.file)
            Snacks.notify("Copied " .. item.file)
          end
        end,
      },
      sources = {
        explorer = {
          layout = { layout = { width = 50, min_width = 50 } },
          -- snacks hardcodes 2-cell tree indents; draw 1-cell ones for the explorer only
          config = function(opts)
            local format = require("snacks.picker.format")
            if not format.explorer_narrow_tree then
              local tree = format.tree
              format.explorer_narrow_tree = true
              format.tree = function(item, picker)
                if picker.opts.source ~= "explorer" then
                  return tree(item, picker)
                end
                local indent = {}
                local node = item
                while node and node.parent do
                  local icon = " "
                  if node == item then
                    icon = node.last and "└" or "├"
                  elseif not node.last then
                    icon = "│"
                  end
                  table.insert(indent, 1, icon)
                  node = node.parent
                end
                return { { table.concat(indent), "SnacksPickerTree" } }
              end
            end
            return require("snacks.picker.source.explorer").setup(opts)
          end,
          win = {
            list = {
              keys = {
                ["<leader>yp"] = { "copy_path", desc = "Copy path" },
              },
            },
          },
        },
      },
    },
  },
}
