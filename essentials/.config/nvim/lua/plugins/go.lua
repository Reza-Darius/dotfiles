return {
  "neovim/nvim-lspconfig",
  opts = function(_, opts)
    local gopls = opts.servers.gopls.settings.gopls

    gopls.staticcheck = nil
    gopls.gofumpt = true
    gopls.semanticTokens = true

    gopls.analyses = {
      nilness = true,
      unusedparams = true,
      unusedwrite = true,
      useany = true,
    }
  end,
}
