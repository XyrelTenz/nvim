return {
  {
    "xero/miasma.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      -- In NvChad, themes are managed through base46 (registered in lua/themes/miasma.lua)
      -- and can be searched/switched via <leader>th or `:Telescope themes`.
      -- If you wish to bypass base46 and force the raw colorscheme, uncomment:
      -- vim.cmd("colorscheme miasma")
    end,
  },
}
