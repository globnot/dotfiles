-- Explorateur de fichiers en barre latérale (Espace puis e), comme celui de
-- VS Code. .claude masqué, comme files.exclude du profil VS Code.
return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  lazy = false, -- chargé au démarrage pour s'ouvrir sur "nvim <dossier>"
  keys = {
    { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "Explorateur de fichiers" },
  },
  opts = {
    filters = {
      dotfiles = false,
      git_ignored = false,
      custom = { "^\\.claude$" }, -- regex Vim, pas Lua : \. pour un point littéral
    },
  },
}
