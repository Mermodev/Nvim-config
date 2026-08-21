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
    ["<leader>mp"] = {"<cmd>Markview toggle<CR>", "Toggle markdown preview."},
    ["<leader>ms"] = {"<cmd>Markview splitToggle<CR>", "Toggle markdown split preview."},
    ["<leader>mo"] = {"<cmd>Markview splitOpen<CR>", "Open markdown split preview."},
    ["<leader>mc"] = {"<cmd>Markview splitClose<CR>", "Close markdown split preview."},
    ["<leader>mh"] = {"<cmd>Markview HybridToggle<CR>", "Toggle markdown hybrid mode."},
    ["<leader>mr"] = {"<cmd>Markview render<CR>", "Refresh markdown preview."},
    ["<leader>nh"] = {"<cmd>nohlsearch<CR>", "Clear search highlights."}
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
