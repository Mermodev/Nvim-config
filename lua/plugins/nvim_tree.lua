return {
  "nvim-tree/nvim-tree.lua",
  opts = function()
    local api = require("nvim-tree.api")
    return {
      update_cwd = true,
      respect_buf_cwd = true,
      on_attach = function(bufnr)
        api.config.mappings.default_on_attach(bufnr)

        local function opts(desc)
          return {
            desc = "nvim-tree: " .. desc,
            buffer = bufnr,
            noremap = true,
            silent = true,
            nowait = true,
          }
        end
        vim.keymap.set("n", "gf", api.tree.change_root_to_node, opts("Focus folder")) -- INFO: gf and gh commands only work while the tree window is active+
        vim.keymap.set("n", "gu", api.tree.change_root_to_parent, opts("Unfocus (go to parent)"))
      end,
    }
  end,
}

