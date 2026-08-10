require "nvchad.mappings"
local map = vim.keymap.set
local function translate(mappings)
  for mode, maps in pairs(mappings) do
    for lhs, mapping in pairs(maps) do
      vim.keymap.set(mode, lhs, mapping[1], {
        desc = mapping[2],
      })
    end
  end
end

translate({
  n = {
    ["<ESC>"] = { "<C-\\><C-n>", "Exit terminal mode" },
  },

  i = {
  },

  o = {
  },

  x = {
  },

  v = {
  },

  t = {
  },
})
