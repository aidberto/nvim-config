-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
vim.cmd.colorscheme("moonfly")
vim.opt.termguicolors = true
-- Lua initialization file
vim.cmd([[colorscheme moonfly]])

-- Enable auto-reading when files change on disk
vim.o.autoread = true

-- Trigger checktime on various events for real-time updates
vim.api.nvim_create_autocmd({ "FocusGained", "TermLeave", "BufEnter", "CursorHold", "CursorHoldI" }, {
  callback = function()
    if vim.fn.mode() ~= "c" then
      vim.cmd("checktime")
    end
  end,
})

vim.opt.number = true
vim.opt.relativenumber = true

require("config.right_line_numbers")

vim.diagnostic.config({
  virtual_text = true, -- Set to false to disable inline text
  signs = true, -- Show icons in the sign column
  underline = true, -- Underline the problematic text
  update_in_insert = false, -- Don't update diagnostics in insert mode
  severity_sort = true, -- Sort diagnostics by severity
})
