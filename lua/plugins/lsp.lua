return {
  {
    "neovim/nvim-lspconfig",
    config = function()
      require("nvchad.configs.lspconfig").defaults()

      vim.lsp.enable({
        "clangd",
        "html",
        "cssls",
      })
    end,
  },
}
