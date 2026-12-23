return {
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    keys = function()
      local keys = {
        {
          "<leader>ha",
          function()
            require("harpoon"):list():add()
          end,
          desc = "Harpoon Add File",
        },
        {
          "<leader>ht",
          function()
            local harpoon = require("harpoon")
            harpoon.ui:toggle_quick_menu(harpoon:list())
          end,
          desc = "Harpoon Toggle Menu",
        },
      }

      -- Jump to slots 1-9 and 0 (slot 10), replace with <leader>h1..h0
      for i = 1, 10 do
        local key = i == 10 and "0" or tostring(i)
        table.insert(keys, {
          "<leader>" .. key,
          function()
            require("harpoon"):list():select(i)
          end,
          desc = "Harpoon File " .. i,
        })
        table.insert(keys, {
          "<leader>h" .. key,
          function()
            require("harpoon"):list():replace_at(i)
          end,
          desc = "Harpoon Replace Slot " .. i,
        })
      end

      return keys
    end,
  },
}
