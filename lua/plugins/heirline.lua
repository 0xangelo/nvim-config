-- No winbar in Neovide: AstroNvim puts LSP breadcrumbs there in the current window, and the file's
-- path in the other windows. Neovim in the terminal keeps it.
return {
  "rebelot/heirline.nvim",
  opts = function(_, opts)
    if vim.g.neovide then opts.winbar = nil end
  end,
}
