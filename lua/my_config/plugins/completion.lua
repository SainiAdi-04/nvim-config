local function gh(repo) return 'https://github.com/' .. repo end

-- snippet engine
vim.pack.add { { src = gh 'L3MON4D3/LuaSnip', version = vim.version.range '2.*' } }
vim.cmd.packadd('LuaSnip')
require('luasnip').setup {}

-- autocompletion engine
vim.pack.add { { src = gh 'saghen/blink.cmp', version = vim.version.range '1.*' } }
vim.cmd.packadd('blink.cmp')

require('blink.cmp').setup {
  keymap = {
    preset = 'default',
    ['<CR>'] = { 'accept', 'fallback' }
    -- default keymaps:
    -- <c-y>     accept completion
    -- <c-e>     hide menu
    -- <c-space> open menu
    -- <c-k>     toggle signature help
    -- <c-n>/<c-p> or arrows: navigate items
  },

  appearance = {
    nerd_font_variant = 'mono',
  },

  completion = {
    documentation = {
      auto_show = true,        -- auto show docs popup
      auto_show_delay_ms = 300,
    },
  },

  sources = {
    default = { 'lsp', 'path', 'snippets' },
  },

  snippets = { preset = 'luasnip' },

  fuzzy = { implementation = 'lua' },

  signature = { enabled = true },  -- shows function signature while typing args
}