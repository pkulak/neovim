vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")
vim.keymap.set("x", "J", ":m '>+1<CR>gv=gv", { desc = "Moves Line Down" })
vim.keymap.set("x", "K", ":m '<-2<CR>gv=gv", { desc = "Moves Line Up" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Scroll Down" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Scroll Up" })
vim.keymap.set("n", "n", "nzzzv", { desc = "Next Search Result" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous Search Result" })

vim.keymap.set("n", "<leader><leader>[", "<cmd>bprev<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<leader><leader>]", "<cmd>bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<leader><leader>l", "<cmd>b#<CR>", { desc = "Last buffer" })
vim.keymap.set("n", "<leader><leader>d", "<cmd>bdelete<CR>", { desc = "delete buffer" })

-- Remap for dealing with word wrap
vim.keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })

vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Open floating diagnostic message" })
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostics list" })

vim.keymap.set("n", "=s", ":%sort<CR>", { silent = true, desc = "Sort" })

-- Keep deletes out of the system clipboard. Use it only for explicit yanks and pastes.
vim.keymap.set({ "n", "x" }, "<leader>y", '"+y', { silent = true, desc = "Yank to clipboard" })
vim.keymap.set("n", "<leader>Y", '"+yy', { silent = true, desc = "Yank line to clipboard" })
vim.keymap.set("x", "<leader>Y", '"+Y', { silent = true, desc = "Yank lines to clipboard" })
vim.keymap.set({ "n", "x" }, "<leader>p", '"+p', { silent = true, desc = "Paste from clipboard" })

require("better_escape").setup({
  default_mappings = false,
  mappings = {
    i = {
      j = {
        k = "<Esc>",
        x = "<Esc>:x<CR>",
      },
    },
  },
})
