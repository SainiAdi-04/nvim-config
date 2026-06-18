local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add({ gh 'windwp/nvim-autopairs' })
vim.cmd.packadd('nvim-autopairs')

require('nvim-autopairs').setup({
  check_ts = true,  -- use treesitter to check for pairs
})