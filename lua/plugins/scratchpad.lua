return {
  "athar-qadri/scratchpad.nvim",
  event = "VeryLazy",
  opts = {},
  dependencies = {"nvim-lua/plenary.nvim"},
  config = function()
    local scratchpad = require("scratchpad")
    scratchpad:setup({ settings = { sync_on_ui_close = true } })
  end,
  keys = {
    {"<Leader>sc", 
      function()
        local scratchpad = require("scratchpad")
        scratchpad.ui:new_scratchpad()
      end, desc = "Open up scratch pad."}
  },
}
