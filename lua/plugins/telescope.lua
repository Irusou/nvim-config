return {
  "nvim-telescope/telescope.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  config = function()
    local actions = require("telescope.actions")
    require("telescope").setup({
      defaults = {
        mappings = {
          i = {
            ["<C-c>"] = actions.close,
            ["<C-q>"] = actions.close
          },
          n = {
            ["q"] = actions.close
          },
        },
        file_ignore_patterns = {
          -- VCS / editor
          "^%.git[/\\]",
          "%.idea[/\\]",
          "%.vscode[/\\]",

          -- JS / TS / React / Node
          "node_modules[/\\]",
          "dist[/\\]",
          "build[/\\]",
          "%.next[/\\]",
          "coverage[/\\]",
          "%.min%.js",
          "package%-lock%.json",
          "yarn%.lock",
          "pnpm%-lock%.yaml",
          "%.js%.vim.keymap.set$",
          "%.css%.vim.keymap.set$",

          -- Java / Rust
          "target[/\\]",
          "%.gradle[/\\]",
          "%.class$",
          "%.jar$",
          "Cargo%.lock",

          -- Go
          "vendor[/\\]",

          -- Python
          "__pycache__[/\\]",
          "%.pyc$",
          "%.venv[/\\]",
          "venv[/\\]",
          "%.mypy_cache[/\\]",
          "%.ruff_cache[/\\]",
          "%.pytest_cache[/\\]",
          "%.egg%-info[/\\]",

          -- C
          "%.o$",
          "%.a$",
          "%.so$",
          "%.out$",
          "%.cache[/\\]",

          -- C#
          "bin[/\\]",
          "obj[/\\]",
          "%.dll$",
          "%.exe$",
          "%.pdb$",
        },
        pickers = {
          find_files = {
            hidden = true,
            find_command = {
              "fd", "--type", "f", "--hidden",
              "--exclude", "node_modules",
              "--exclude", ".git",
            },
          },
        },
      },
    })
    local builtin = require("telescope.builtin")

    vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find files" })
    vim.keymap.set("n", "<leader>fa", function()
      builtin.find_files({ hidden = true, no_ignore = true, file_ignore_patterns = {} })
    end, { desc = "Find hidden files" })
    vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live grep" })
    vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Buffers" })
  end,
}
