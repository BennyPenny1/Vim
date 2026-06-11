-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.cursorcolumn = false
vim.lsp.inlay_hint.enable(false)
vim.g.lazyvim_enable_inlay_hints = false
vim.api.nvim_create_autocmd("ColorScheme", {
    pattern = "*",
    callback = function()
        vim.api.nvim_set_hl(0, "IblScope", { fg = "#3a3a3a" })
        vim.api.nvim_set_hl(0, "IblIndent", { fg = "#2a2a2a" })
    end,
})
