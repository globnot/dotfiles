vim.g.mapleader = " "

-- Login 42 pour le header std (plugin/stdheader.vim) : indépendant de $USER
-- système, qui vaut "globnot" ici, pas le login étudiant.
vim.g.user42 = "aborda"

require "options"
require "autocmds"
require "mappings"

-- Partie IDE (plugins, LSP, thème, explorateur...) seulement dans un vrai
-- Neovim : dans VS Code (extension vscode-neovim), c'est VS Code qui fournit
-- tout ça, et charger ces plugins là-bas recréerait des conflits d'affichage.
if not vim.g.vscode then
  require "ide"
end
