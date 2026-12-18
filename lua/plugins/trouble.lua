return {
  "folke/trouble.nvim",
  cmd = "Trouble",
  opts = {
    focus = true,        -- jump into the Trouble window when it opens
    auto_close = true,   -- close it when the list is empty
    auto_preview = true, -- preview the item under the cursor
    modes = {
      errors = {
        mode = "diagnostics",
        filter = function(items)
          return vim.tbl_filter(function(item)
            return item.severity == vim.diagnostic.severity.ERROR
          end, items)
        end,
      },
      buf_diagnostics = {
        mode = "diagnostics",
        filter = { buf = 0 },
      },
    },
  },
  keys = {
    { "<leader>ja", "<cmd>Trouble buf_diagnostics toggle<cr>", desc = "Buffer diagnostics (all types)" },
    { "<leader>je", "<cmd>Trouble errors toggle<cr>",          desc = "Project errors only" },
    {
      "[q",
      function()
        if require("trouble").is_open() then
          require("trouble").prev({ skip_groups = true, jump = true })
        else
          local ok, err = pcall(vim.cmd.cprev)
          if not ok then vim.notify(err, vim.log.levels.ERROR) end
        end
      end,
      desc = "Previous Trouble/Quickfix item",
    },
    {
      "]q",
      function()
        if require("trouble").is_open() then
          require("trouble").next({ skip_groups = true, jump = true })
        else
          local ok, err = pcall(vim.cmd.cnext)
          if not ok then vim.notify(err, vim.log.levels.ERROR) end
        end
      end,
      desc = "Next Trouble/Quickfix item",
    },
  },
}
