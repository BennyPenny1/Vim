return {
  {
    "abecodes/tabout.nvim",
    event = "InsertCharPre",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
    },
    opts = {
      -- Let blink.cmp own <Tab> / <S-Tab> so snippets and Copilot stay intact
      tabkey = "",
      backwards_tabkey = "",
      act_as_tab = false,
      act_as_shift_tab = false,
      enable_backwards = true,
      completion = false,
      tabouts = {
        { open = "'", close = "'" },
        { open = '"', close = '"' },
        { open = "`", close = "`" },
        { open = "(", close = ")" },
        { open = "[", close = "]" },
        { open = "{", close = "}" },
      },
      ignore_beginning = true,
      exclude = {},
    },
  },
  {
    "saghen/blink.cmp",
    optional = true,
    opts = function(_, opts)
      opts.keymap = opts.keymap or {}
      opts.keymap["<Tab>"] = {
        LazyVim.cmp.map({ "snippet_forward", "ai_nes", "ai_accept" }),
        function()
          if not package.loaded["tabout"] then
            return
          end
          local before = vim.api.nvim_win_get_cursor(0)
          require("tabout").tabout()
          local after = vim.api.nvim_win_get_cursor(0)
          if before[1] ~= after[1] or before[2] ~= after[2] then
            return true
          end
        end,
        "fallback",
      }
    end,
  },
}
