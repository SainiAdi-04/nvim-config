local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add({
  { src = gh 'vague-theme/vague.nvim' },
})

vim.cmd.packadd('vague.nvim')

require("vague").setup({
  -- default options, tweak as you like
  transparent = false,
  style = {
    comments = "italic",
    keywords = "bold",
    functions = "NONE",
    strings = "italic",
  },
    colors = {
    bg = '#000000',          -- changed to black
    inactiveBg = '#0d0d0d',  -- slightly off-black for inactive windows
    fg = '#cdcdcd',
    floatBorder = '#878787',
    line = '#141414',        -- slightly lighter than bg so current line is visible
    comment = '#606079',
    builtin = '#b4d4cf',
    func = '#c48282',
    string = '#e8b589',
    number = '#e0a363',
    property = '#c3c3d5',
    constant = '#aeaed1',
    parameter = '#bb9dbd',
    visual = '#333738',
    error = '#d8647e',
    warning = '#f3be7c',
    hint = '#7e98e8',
    operator = '#90a0b5',
    keyword = '#6e94b2',
    type = '#9bb4bc',
    search = '#405065',
    plus = '#7fa563',
    delta = '#f3be7c',
  },
})

vim.cmd.colorscheme("vague")