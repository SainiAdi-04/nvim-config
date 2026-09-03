vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- better window navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to lower window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })

-- stay in indent mode when indenting in visual mode
vim.keymap.set("v", "<", "<gv", { desc = "Indent left" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right" })

-- run current Go file
vim.keymap.set("n", "<leader>r", function()
    vim.cmd("split")
    vim.cmd("terminal go run " .. vim.fn.expand("%"))
end, { desc = "Run Go file" })