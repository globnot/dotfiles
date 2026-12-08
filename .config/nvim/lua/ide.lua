-- Neovim façon profil VS Code "42". Les plugins sont dans lua/plugins/ (un
-- fichier par plugin), ce fichier-ci gère le reste.

-- nvim-tree remplace l'explorateur intégré (netrw) : il faut le désactiver
-- avant le chargement des plugins.
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Gestionnaire de plugins (:Lazy pour voir/mettre à jour). S'installe tout
-- seul au premier lancement.
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = { import = "plugins" },
  change_detection = { notify = false },
})

vim.opt.number = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes" -- colonne git/erreurs toujours là, le texte ne saute pas

-- Erreurs affichées en bout de ligne, comme les soulignements de VS Code
-- (désactivé par défaut depuis Neovim 0.11).
vim.diagnostic.config({ virtual_text = true })

-- Passer d'une fenêtre à l'autre (explorateur <-> fichier) en un raccourci,
-- au lieu de Ctrl+W puis h/j/k/l.
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Fenêtre de gauche" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Fenêtre du bas" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Fenêtre du haut" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Fenêtre de droite" })

-- gd = aller à la définition (K = survol, grn = renommer, gra = actions,
-- grr = références : déjà fournis par Neovim).
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    vim.keymap.set("n", "gd", vim.lsp.buf.definition,
      { buffer = args.buf, desc = "Aller à la définition" })
  end,
})

-- Sauvegarde auto en sortant du mode insertion ou après une modif en mode
-- normal (équivalent de "files.autoSave": "afterDelay").
vim.api.nvim_create_autocmd({ "InsertLeave", "TextChanged" }, {
  callback = function(args)
    local bo = vim.bo[args.buf]
    if bo.modified and bo.buftype == "" and not bo.readonly
        and vim.api.nvim_buf_get_name(args.buf) ~= "" then
      vim.b[args.buf].autosaving = true
      vim.api.nvim_buf_call(args.buf, function() vim.cmd("silent! write") end)
      vim.b[args.buf].autosaving = false
    end
  end,
})

-- Formatage à la sauvegarde via le LSP (clangd, gopls), comme VS Code.
-- Seulement C++ et Go : le C suit la norme 42, qu'un formateur casserait.
-- Pas sur la sauvegarde auto non plus (VS Code fait pareil), sinon le code
-- se reformate sous tes doigts à chaque sortie du mode insertion.
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = { "*.cpp", "*.hpp", "*.go" },
  callback = function(args)
    if vim.b[args.buf].autosaving then return end
    local clients = vim.lsp.get_clients({ bufnr = args.buf, method = "textDocument/formatting" })
    if #clients > 0 then
      vim.lsp.buf.format({ bufnr = args.buf, timeout_ms = 1000 })
    end
  end,
})
