vim.loader.enable()

vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.options")
require("config.keymaps")
require("config.ui")
require("config.picker")
require("config.lsp")
require("config.treesitter")
require("config.formatting")

-- Let Neovim handle pending input before setting up the rest of the UI.
vim.api.nvim_create_autocmd("UIEnter", {
  once = true,
  callback = vim.schedule_wrap(function()
    require("config.completion")
    require("nvim-surround").setup()
    require("config.statusline")
    require("config.git")
    require("config.whichkey")
  end),
})
