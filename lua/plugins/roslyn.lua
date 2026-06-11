return {
    "seblyng/roslyn.nvim",
    ft = { "cs", "razor" },
    opts = {
        filewatching = "roslyn",
        broad_search = true,
    },
    config = function(_, opts)
        require("roslyn").setup(opts)

        vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(args)
                local client = vim.lsp.get_client_by_id(args.data.client_id)
                if not client or client.name ~= "roslyn" then
                    return
                end
                if vim.bo[args.buf].filetype ~= "razor" then
                    return
                end

                --client.server_capabilities.documentHighlightProvider = nil
                --client.server_capabilities.semanticTokensProvider = nil
                --client.server_capabilities.diagnosticProvider = nil
                client.server_capabilities.foldingRangeProvider = nil
                --client.server_capabilities.documentSymbolProvider = nil
                --client.server_capabilities.completionProvider = nil
                client.server_capabilities.signatureHelpProvider = nil
                --client.server_capabilities.codeActionProvider = nil
                --client.server_capabilities.inlayHintProvider = nil
            end,
        })
    end,
}
