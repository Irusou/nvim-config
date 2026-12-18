return {
  "folke/trouble.nvim",
  cmd = "Trouble",
  opts = {
    focus = true,
    auto_close = false, -- keep the panel open even when empty, so you can tell it ran
    auto_preview = false,
    modes = {
      lsp = { win = { position = "right" } },
      -- errors only, current buffer
      buf_errors = {
        mode = "diagnostics",
        filter = { buf = 0, severity = vim.diagnostic.severity.ERROR },
      },
      -- every severity, current buffer
      buf_diagnostics = {
        mode = "diagnostics",
        filter = { buf = 0 },
      },
    },
  },
  keys = {
    { "<leader>je", "<cmd>Trouble buf_errors toggle<cr>",      desc = "Buffer errors" },
    { "<leader>jb", "<cmd>Trouble buf_diagnostics toggle<cr>", desc = "Buffer diagnostics (all)" },
    { "<leader>ja", "<cmd>Trouble diagnostics toggle<cr>",     desc = "Project diagnostics (all)" },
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
