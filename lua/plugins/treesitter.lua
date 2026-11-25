return {
  {
    "nvim-treesitter/nvim-treesitter",
    init = function()
      vim.api.nvim_create_autocmd("User", {
        pattern = "TSUpdate",
        callback = function()
          require("nvim-treesitter.parsers").move = {
            install_info = {
              url = "https://github.com/0xangelo/tree-sitter-move",
              branch = "main",
              queries = "queries",
            },
          }
        end,
      })
    end,
  },
  {
    "AstroNvim/astrocore",
    opts = {
      treesitter = {
        ensure_installed = { "move" },
      },
    },
  },
}
