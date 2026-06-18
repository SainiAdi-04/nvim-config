local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add({
  { src = gh 'nvim-lua/plenary.nvim' },
  { src = gh 'MunifTanjim/nui.nvim' },
  { src = gh 'nvim-tree/nvim-web-devicons' },
  {
    src = gh 'nvim-neo-tree/neo-tree.nvim',
    version = vim.version.range('3'),
  },
})

vim.cmd.packadd('neo-tree.nvim')

require("neo-tree").setup({})

vim.keymap.set("n", "\\", ":Neotree toggle<CR>", {
  desc = "Toggle Neo-tree",
  noremap = true,
  silent = true,
})