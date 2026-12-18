---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    mappings = {
      n = {
        ["<Leader>bw"] = {
          function()
            -- winsaveview keeps the cursor and scroll position; keeppatterns leaves the search register alone
            local view = vim.fn.winsaveview()
            vim.cmd [[keeppatterns %s/\s\+$//e]]
            vim.fn.winrestview(view)
          end,
          desc = "Trim trailing whitespace",
        },
      },
    },
  },
}
