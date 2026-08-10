return {
  {
    "nvim-lua/plenary.nvim",
    config = function()
      local M = {}
      M.vault_dir = vim.fn.expand("~/Competetive-programming/Vault")
      M.solutions_dir = M.vault_dir .. "/Solutions"
      M.tags_file = M.vault_dir .. "/.vault-tags"
      local function notify(msg, level)
        vim.notify("[Vault] " .. msg, level or vim.log.levels.INFO)
      end
      local function ensure_dir(path)
        vim.fn.mkdir(path, "p")
      end
      local function read_lines(path)
        if vim.fn.filereadable(path) == 0 then
          return {}
        end
        return vim.fn.readfile(path)
      end
      local function write_lines(path, lines)
        ensure_dir(vim.fn.fnamemodify(path, ":h"))
        vim.fn.writefile(lines, path)
      end
      local function load_tags()
        local tags = {}
        for _, tag in ipairs(read_lines(M.tags_file)) do
          tag = vim.trim(tag)
          if tag ~= "" then
            tags[tag] = true
          end
        end
        return tags
      end

      local function save_tags(tags)
        local list = {}
        for tag in pairs(tags) do
          table.insert(list, tag)
        end
        table.sort(list)
        write_lines(M.tags_file, list)
      end

      local function current_file()
        local path = vim.api.nvim_buf_get_name(0)
        if path == "" then
          notify("Current buffer has no file", vim.log.levels.ERROR)
          return nil
        end
        return vim.fn.fnamemodify(path, ":p")
      end
      local function vault_file()
        local source = current_file()
        if not source then
          return nil
        end
        local filename = vim.fn.fnamemodify(source, ":t:r")
        return M.solutions_dir .. "/" .. filename .. ".md"
      end

      local function source_to_markdown(path, tags)
        local filename = vim.fn.fnamemodify(path, ":t")
        local lines = read_lines(path)
        local result = {
          "---",
          "tags:",
        }
        for _, tag in ipairs(tags) do
          table.insert(result, "  - " .. tag)
        end
        table.insert(result, "---")
        table.insert(result, "")
        table.insert(result, "# " .. filename)
        table.insert(result, "")
        table.insert(result, "```cpp")
        for _, line in ipairs(lines) do
          table.insert(result, line)
        end
        table.insert(result, "```")
        return result
      end
      local function select_tags(callback)
        local tags = load_tags()
        local available = {}

        for tag in pairs(tags) do
          table.insert(available, tag)
        end

        table.sort(available)

        vim.ui.input({
          prompt = "Tags (comma separated): ",
        }, function(input)
          if not input then
            return
          end

          local selected = {}

          for tag in input:gmatch("[^,%s]+") do
            table.insert(selected, tag)
          end

          callback(selected)
        end)
      end

      local function create()
        local source = current_file()

        if not source then
          return
        end

        local destination = vault_file()

        if not destination then
          return
        end

        select_tags(function(tags)
          ensure_dir(M.solutions_dir)

          if vim.fn.filereadable(destination) == 1 then
            vim.fn.delete(destination)
          end

          local markdown = source_to_markdown(source, tags)

          write_lines(destination, markdown)

          local all_tags = load_tags()

          for _, tag in ipairs(tags) do
            all_tags[tag] = true
          end

          save_tags(all_tags)

          notify("Created " .. destination)
        end)
      end

      vim.api.nvim_create_user_command("Vault", function()
        create()
      end, {})
    end,
  },
}
