return {
  {
    "ilof2/posterpole.nvim",
    priority = 1000,
    config = function()
      local posterpole = require("posterpole")

      posterpole.setup({
        transparent = false,
        dim_inactive = false,
        lualine = {
          transparent = true,
        },
      })
    end,
  },
}
