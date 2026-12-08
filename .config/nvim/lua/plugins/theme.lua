-- Gruvbox Light, même thème que VS Code (jdinhlife.gruvbox, "Light Medium").
return {
  "ellisonleao/gruvbox.nvim",
  priority = 1000, -- chargé avant les autres pour qu'ils héritent des couleurs
  config = function()
    vim.o.background = "light"
    require("gruvbox").setup({})
    vim.cmd.colorscheme("gruvbox")
  end,
}
