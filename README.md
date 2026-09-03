# Neovim config

This Neovim setup is a lightweight personal config focused on navigation, search, LSP support, Git integration, and a clean editor experience.

## Leader key

The leader key is the space bar: `<Space>`.

## Keybindings

### Core editing and window movement

- Ctrl+h / Ctrl+j / Ctrl+k / Ctrl+l: move between windows
- Visual mode `<` and `>`: indent left/right while staying in visual mode

### File tree

- `\\`: toggle Neo-tree

### Search and navigation (Telescope)

- `<leader>sh`: search help tags
- `<leader>sk`: search keymaps
- `<leader>sf`: find files in current directory/folder
- `<leader>ss`: open Telescope builtins
- `<leader>sw`: search current word
- `<leader>sg`: live grep
- `<leader>sd`: search diagnostics
- `<leader>sr`: resume previous search
- `<leader>s.`: recent files
- `<leader>sc`: search commands
- `<leader><leader>`: switch buffers
- `<leader>/`: fuzzy search in current buffer
- `<leader>s/`: search in open files
- `<leader>sn`: search Neovim config files

### LSP

- `grn`: rename symbol
- `gra`: code action
- `grD`: go to declaration
- `grr`: go to references
- `gri`: go to implementation
- `grd`: go to definition
- `gO`: open document symbols
- `gW`: open workspace symbols
- `grt`: go to type definition
- `<leader>th`: toggle inlay hints

### Git (gitsigns)

- `]c` / `[c`: jump to next/previous hunk
- `<leader>hs`: stage hunk
- `<leader>hr`: reset hunk
- `<leader>hS`: stage buffer
- `<leader>hR`: reset buffer
- `<leader>hp`: preview hunk
- `<leader>hi`: preview hunk inline
- `<leader>hb`: blame line
- `<leader>hd`: diff against index
- `<leader>hD`: diff against last commit
- `<leader>hq`: send hunks to quickfix
- `<leader>hQ`: send all hunks to quickfix
- `<leader>tb`: toggle current line blame
- `<leader>tw`: toggle word diff

### Completion

The completion plugin uses Blink.cmp defaults:

- `<CR>`: accept completion
- `<C-e>`: hide completion menu
- `<C-space>`: open completion menu
- `<C-k>`: toggle signature help
- `<C-n>` / `<C-p>` or arrow keys: move through items

## Plugins installed

### UI and appearance

- `vague.nvim` – colorscheme
- `lualine.nvim` – statusline
- `nvim-web-devicons` – icons for UI elements

### Navigation and search

- `neo-tree.nvim` – file explorer
- `telescope.nvim` – fuzzy finder and search UI
- `telescope-ui-select.nvim` – better UI selection prompts
- `telescope-fzf-native.nvim` – faster fuzzy matching when available

### Editing and syntax

- `nvim-treesitter` – syntax highlighting and parsing
- `nvim-autopairs` – automatic bracket/quote pairing

### LSP and completion

- `nvim-lspconfig` – LSP config integration
- `mason.nvim` – install/manage LSP servers
- `mason-lspconfig.nvim` – Mason + LSP bridge
- `mason-tool-installer.nvim` – install configured tools automatically
- `fidget.nvim` – LSP status notifications
- `blink.cmp` – autocompletion engine
- `LuaSnip` – snippet engine

### Git

- `gitsigns.nvim` – Git changes in the gutter and hunks

### Supporting dependencies

- `plenary.nvim`
- `nui.nvim`

## Treesitter parsers enabled

- bash
- lua
- typescript
- javascript
- tsx
- json
- rust
- python
- markdown
- markdown_inline
- vim
- vimdoc

## How to add future keybindings

Use this simple workflow:

1. Decide whether the mapping belongs in the core config or a plugin-specific file.
2. Add the mapping in the relevant file:
   - general mappings: `lua/my_config/core/keymaps.lua`
   - plugin-specific mappings: the matching plugin file in `lua/my_config/plugins/`
3. Use `vim.keymap.set(...)` with a clear description.
4. Reload your config or restart Neovim.

Example:

```lua
vim.keymap.set('n', '<leader>xx', function()
  print('hello')
end, { desc = 'Example mapping' })
```

## How to add future plugins

1. Create or update a plugin module under `lua/my_config/plugins/`.
2. Add the plugin with `vim.pack.add({...})`.
3. Load it with `vim.cmd.packadd(...)` if needed.
4. Call `require('plugin-name').setup({...})`.
5. Make sure the plugin is required from `init.lua`.

Example structure:

```lua
local function gh(repo)
  return 'https://github.com/' .. repo
end

vim.pack.add({
  { src = gh 'owner/plugin-name' },
})

vim.cmd.packadd('plugin-name')
require('plugin-name').setup({})
```

## Folder structure

- Keep plugin-specific settings in their own file under `lua/my_config/plugins/`.
- Keep general editor defaults in `lua/my_config/core/options.lua`.
- Keep personal mappings in `lua/my_config/core/keymaps.lua` unless they are specific to one plugin.
