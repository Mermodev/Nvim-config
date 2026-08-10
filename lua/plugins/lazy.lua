return {
  {
    "folke/lazy.nvim",
    opts = {
      defaults = { lazy = true },
      install = { colorscheme = { "nvchad" } },
      ui = {
        icons = {
          ft = "",
          lazy = "󰂠 ",
          loaded = "",
          not_loaded = "",
        },
      },
      performance = {
        rtp = {
          disabled_plugins = {
            "2html_plugin",
            "tohtml",
            "getscript",
            "getscriptPlugin",
            "gzip",
            "logipat",
            "vimball",
            "vimballPlugin",
            "zip",
            "zipPlugin",
            "netrw",
            "netrwPlugin",
            "netrwSettings",
            "netrwFileHandlers",
            "tar",
            "tarPlugin",
            "rrhelper",
            "spellfile_plugin",
            "tutor",
            "rplugin",
            "syntax",
            "synmenu",
            "optwin",
            "compiler",
            "bugreport",
            "ftplugin",
          },
        },
      },
    },
  },
}
