return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = {
        enabled = false,
      },
      servers = {
        -- Prevent mason-lspconfig from auto-enabling nvim-lspconfig's roslyn_ls alongside roslyn.nvim
        roslyn_ls = { enabled = false },
        -- Required by roslyn.nvim for Razor/Blazor co-hosting and web development
        html = {},
        cssls = {},
      },
    },
  },
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "roslyn-language-server",
        "html-lsp",
        "css-lsp",
      },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "c_sharp",
        "razor",
        "css",
        "html",
        "cpp",
        "python",
      },
    },
  },
}
