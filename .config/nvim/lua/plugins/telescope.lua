-- Recherche floue : Ctrl+P pour ouvrir un fichier du projet (comme VS Code),
-- Espace puis f g pour chercher du texte dans tout le projet (Ctrl+Maj+F).
return {
  "nvim-telescope/telescope.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  cmd = "Telescope",
  keys = {
    { "<C-p>", "<cmd>Telescope find_files<cr>", desc = "Ouvrir un fichier" },
    { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Chercher dans le projet" },
  },
}
