-- Menu d'autocomplétion pendant la frappe, comme IntelliSense : flèches pour
-- choisir, Entrée pour valider, Ctrl+Espace pour l'ouvrir à la main.
return {
  "saghen/blink.cmp",
  version = "1.*", -- version publiée : télécharge un binaire précompilé
  opts = {
    keymap = { preset = "enter" },
    completion = { documentation = { auto_show = true } },
  },
}
