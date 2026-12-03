return {
  "seblyng/roslyn.nvim",
  ft = { "cs", "razor" },
  config = function()
    vim.lsp.config("roslyn", {
      cmd = {
        "roslyn-language-server",
        "--logLevel", "Information",
        "--extensionLogDirectory", vim.fs.joinpath(vim.uv.os_tmpdir(), "roslyn_ls", "logs"),
        "--stdio",
      },
    })
    require("roslyn").setup({})
  end,
}
