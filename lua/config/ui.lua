require("catppuccin").setup({
  custom_highlights = {
    LineNr = { fg = "#bb9af7" },
    MySnacksIndent = { fg = "#32a88f" },
    GitSignsAdd = { fg = "#04de21" },
    GitSignsChange = { fg = "#83fce6" },
    GitSignsDelete = { fg = "#fa2525" },
  },
})
vim.cmd.colorscheme("catppuccin-mocha")

require("snacks").setup({
  picker = {},
  git = {},
  terminal = {},
  scope = {},
  indent = {
    scope = {
      hl = "MySnacksIndent",
    },
    chunk = {
      hl = "MySnacksIndent",
    },
  },
  statuscolumn = {
    left = { "mark", "git" }, -- priority of signs on the left (high to low)
    right = { "sign", "fold" }, -- priority of signs on the right (high to low)
    folds = {
      open = false, -- show open fold icons
      git_hl = false, -- use Git Signs hl for fold icons
    },
    git = {
      -- patterns to match Git signs
      patterns = { "GitSign", "MiniDiffSign" },
    },
    refresh = 50, -- refresh at most every 50ms
  },
})

vim.keymap.set("n", "<c-\\>", function()
  Snacks.terminal.open()
end, { desc = "Snacks Terminal" })
