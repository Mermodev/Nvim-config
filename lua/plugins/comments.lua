return {
  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" }, 
    lazy = false, 
    opts = {
      signs = true,
      signs_priority = 10,
      keywords = {
        todo = {
          icon = "✎ ", color = "todo",
          alt = {"TODO", "BEGIN", "DO", "MAKE", "FINISH", "CONTINUE", "FIX", "OPTIMIZE"},
        }, -- TODO:: Optimize in near future
        PERF = {
          icon = " ", color = "performance",
          alt = {"TIME", "MEMORY", "TLE", "MLE", "RE", "OPTIMAL"},
        }, -- PERF:: Works fast, I think.
        NOTE = {
          icon = " ", color = "notes",
          alt = {"IDEA", "PLAN", "NOTES", "SUBTASK", "SOLVE", "INFO"},
        }, -- NOTE:: It should work
        TEST = {
          icon = "⏲", color = "test",
          alt = {"INPUT", "OUTPUT", "TEST", "FAILED", "PASSED", "DEBUG", "EDGECASE"},
        }, -- TEST:: Does it work?
        ERROR = {
          icon = " ", color = "error",
          alt = {"WARNING", "WA", "WHAT"},
        }, -- ERROR:: It works
        STATUS = {
          icon = "✔ ", color = "status",
          alt = {"FINISHED", "OPEN", "WORKING", "FIXED", "TEMPORARY", "TEMP", "BULLSHIT"},
        } -- STATUS:: Finished
      },
      gui_style = {
        fg = "NONE",
        bg = "BOLD",
      },
      merge_keywords = true,
      highlight = {
        multiline = false,
        before = "",
        keyword = "wide",
        after = "fg",
        pattern = [[.*<(KEYWORDS)\s*:]],
        comments_only = true,
        max_line_len = 1000,
        exclude = {},
      },
      colors = {
        todo = {"#0c1ee8"},
        test = {"#bb0cf5"},
        error = {"#e80c0c"},
        notes = {"#27f29d"},
        status = {"#e80c89"},
        performance = {"#f5ed0c"},
      },
      search = {
        command = "rg",
        args = {
          "--column",
          "--no-heading",
          "--color=never",
          "--line-number",
          "--with-filename",
        },
        pattern = [[\b(KEYWORDS):]],
      },
    },
  }, 
}
