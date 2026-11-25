-- if true then return end -- REMOVE THIS LINE TO ACTIVATE THIS FILE

-- This will run last in the setup process.
-- This is just pure lua so anything that doesn't
-- fit in the normal config locations above can go here

-- Kitty margin management
-- https://www.reddit.com/r/KittyTerminal/comments/1auxxcc/comment/nfzpe77/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button
if not vim.g.neovide then
  vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
      vim.cmd "silent !kitty @ set-spacing margin=-10"
      -- vim.defer_fn(function() vim.cmd "silent !kitty @ set-spacing margin=-10" end, 100)
    end,
  })
  vim.api.nvim_create_autocmd("VimLeave", {
    callback = function() vim.cmd "silent !kitty @ set-spacing margin=default" end,
  })
end

-- gruvbox-baby is dark-only. Neovide 0.16+ sets 'background' to match the macOS appearance unless
-- it was set already, and with "light" the groups gruvbox-baby doesn't define (WinBar, for one) fall
-- back to Neovim's light defaults: the winbar turns into a white bar.
vim.opt.background = "dark"

vim.opt.wrap = true          -- enable visual line wrapping
vim.opt.linebreak = true     -- wrap at word boundaries (don't split words)
