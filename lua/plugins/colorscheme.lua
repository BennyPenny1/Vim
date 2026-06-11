return {
  {
    "projekt0n/github-nvim-theme",
    lazy = false,
    priority = 1000,

    config = function()
      require("github-theme").setup({
        options = {
          transparent = false,
          hide_end_of_buffer = true,
          dim_inactive = false,
        },

        groups = {
          all = {
            Normal = { bg = "#000000" },
            NormalNC = { bg = "#000000" },
            NormalFloat = { bg = "#000000" },
            FloatBorder = { bg = "#000000", fg = "#30363d" },
            SignColumn = { bg = "#000000" },
            FoldColumn = { bg = "#000000" },

            CursorLine = { bg = "NONE" },
            CursorLineNr = { fg = "#c9d1d9", bold = true },
            LineNr = { fg = "#484f58" },

            NeoTreeNormal = { bg = "#000000" },
            NeoTreeNormalNC = { bg = "#000000" },

            StatusLine = { bg = "#000000" },
            StatusLineNC = { bg = "#000000" },

            VertSplit = { fg = "#161b22" },
            WinSeparator = { fg = "#161b22" },

            Pmenu = { bg = "#0d1117" },
            PmenuSel = { bg = "#1f2937" },

            DiagnosticError = { fg = "#ff0000" },
            DiagnosticWarn = { fg = "#ffa500" },

            DiagnosticVirtualTextError = {
              fg = "#ff0000",
              bg = "NONE",
            },

            DiagnosticVirtualTextWarn = {
              fg = "#ffa500",
              bg = "NONE",
            },

            Whitespace = { fg = "#59A5FC" },

            Search = {
              bg = "#264f78",
              fg = "#ffffff",
            },

            IncSearch = {
              bg = "#e3b341",
              fg = "#000000",
            },

            TelescopeNormal = { bg = "#000000" },

            TelescopeBorder = {
              bg = "#000000",
              fg = "#30363d",
            },

            LazyNormal = { bg = "#000000" },
            MasonNormal = { bg = "#000000" },
          },
        },
      })
    end,
  },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "github_dark_default",
    },
  },
}
