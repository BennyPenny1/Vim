return {
  {
    "jake-stewart/multicursor.nvim",
    branch = "1.0",
    event = "VeryLazy",
    config = function()
      local mc = require("multicursor-nvim")
      mc.setup()

      local map = vim.keymap.set

      -- Add cursor below / above
      map({ "n", "x" }, "<leader>mc", function()
        mc.lineAddCursor(1)
      end, { desc = "Multicursor Add Below" })
      map({ "n", "x" }, "<leader>mC", function()
        mc.lineAddCursor(-1)
      end, { desc = "Multicursor Add Above" })

      -- Match occurrences
      map({ "n", "x" }, "<leader>mn", function()
        mc.matchAddCursor(1)
      end, { desc = "Multicursor Next Match" })
      map({ "n", "x" }, "<leader>mN", function()
        mc.matchAddCursor(-1)
      end, { desc = "Multicursor Prev Match" })
      map({ "n", "x" }, "<leader>mp", function()
        mc.matchSkipCursor(1)
      end, { desc = "Multicursor Skip Match" })
      map({ "n", "x" }, "<leader>ma", mc.matchAllAddCursors, { desc = "Multicursor All Matches" })

      -- Add cursor on each selected line (visual mode)
      map("x", "<leader>ml", mc.insertVisual, { desc = "Multicursor Per Line (Insert)" })
      map("x", "<leader>mL", mc.appendVisual, { desc = "Multicursor Per Line (Append)" })

      -- Clear all extra cursors
      map({ "n", "x" }, "<leader>mx", mc.clearCursors, { desc = "Multicursor Clear All" })

      -- Active multicursor layer
      mc.addKeymapLayer(function(layerSet)
        layerSet({ "n", "x" }, "<left>", mc.prevCursor)
        layerSet({ "n", "x" }, "<right>", mc.nextCursor)
        layerSet({ "n", "x" }, "<leader>mp", mc.deleteCursor, { desc = "Multicursor Remove Current" })
        layerSet("n", "<esc>", function()
          if not mc.cursorsEnabled() then
            mc.enableCursors()
          else
            mc.clearCursors()
          end
        end)
      end)

      local hl = vim.api.nvim_set_hl
      hl(0, "MultiCursorCursor", { reverse = true })
      hl(0, "MultiCursorVisual", { link = "Visual" })
      hl(0, "MultiCursorSign", { link = "SignColumn" })
      hl(0, "MultiCursorMatchPreview", { link = "Search" })
      hl(0, "MultiCursorDisabledCursor", { reverse = true })
      hl(0, "MultiCursorDisabledVisual", { link = "Visual" })
      hl(0, "MultiCursorDisabledSign", { link = "SignColumn" })
    end,
  },
}
