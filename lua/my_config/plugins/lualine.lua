local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add({
  gh 'nvim-tree/nvim-web-devicons',
  gh 'nvim-lualine/lualine.nvim',
})

vim.cmd.packadd('nvim-web-devicons')
vim.cmd.packadd('lualine.nvim')

require('lualine').setup({
  options = {
    theme = 'auto',              -- auto picks from your colorscheme
    component_separators = '|',
    section_separators = { left = '', right = '' },
    globalstatus = true,         -- single statusline across all splits
  },
  sections = {
    lualine_a = { 'mode' },
    lualine_b = { 'branch', 'diff', 'diagnostics' },
    lualine_c = { { 'filename', path = 1 } },  -- relative path
    lualine_x = { 'encoding', 'filetype' },
    lualine_y = { 'progress' },
    lualine_z = { 'location' },
  },
})