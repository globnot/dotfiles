-- Intelligence du code (complétion, erreurs, aller à la définition) via les
-- serveurs installés par pacman : clangd (C/C++, comme l'extension clangd de
-- VS Code) et gopls (Go). nvim-lspconfig ne fournit que leurs réglages par
-- défaut, le client LSP est intégré à Neovim.
return {
  "neovim/nvim-lspconfig",
  dependencies = { "saghen/blink.cmp" },
  config = function()
    vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })
    vim.lsp.enable({ "clangd", "gopls" })
  end,
}
