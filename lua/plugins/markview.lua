return {
  {
    "OXY2DEV/markview.nvim",
    ft = { "markdown", "quarto", "rmd" },

    opts = {
      preview = {
        enable = true,
        filetypes = { "markdown", "quarto", "rmd" },

        splitview_winopts = {
          split = "right",
        },
      },
    },
  },
}
