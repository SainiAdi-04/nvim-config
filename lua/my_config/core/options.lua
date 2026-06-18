vim.opt.number = true          -- show line numbers
vim.opt.relativenumber = true  -- relative line numbers (great for jumping)
vim.opt.tabstop = 2            -- 2 spaces for a tab
vim.opt.shiftwidth = 1         -- 2 spaces for indent
vim.opt.expandtab = true       -- spaces instead of tabs
vim.opt.wrap = false           -- no line wrapping
vim.opt.cursorline = true      -- highlight current line
vim.opt.termguicolors = true   -- full color support
vim.opt.signcolumn = "yes"     -- always show sign column (prevents layout shifts)
vim.opt.clipboard = "unnamedplus" -- sync with system clipboard
vim.diagnostic.config({
  virtual_text = true,       -- show error message inline at end of line
  signs = true,              -- show signs in the gutter (left column)
  underline = true,          -- underline the problematic code
  update_in_insert = true,   -- don't show while typing
  severity_sort = true,      -- errors before warnings
})
-- vim.opt.smartindent = true   -- auto indent based on code syntax
-- vim.opt.autoindent = true    -- copy indent from current line to new line