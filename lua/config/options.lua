-- Disable termsync when launched as a subprocess editor to avoid
-- "Did not detect DSR response" warnings
if vim.env.MATUI_EDITOR or vim.env.GIT_EDITOR or vim.env.SUDO_EDITOR or vim.env.JJ_EDITOR then
  vim.o.termsync = false
end

vim.o.background = "dark"
vim.o.termguicolors = true
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
vim.wo.number = true
vim.wo.relativenumber = true
vim.wo.signcolumn = "yes"
vim.opt.scrolloff = 10
vim.o.breakindent = true
vim.o.linebreak = true

vim.opt.inccommand = "split"
vim.o.ignorecase = true
vim.o.smartcase = true

vim.opt.cpoptions:append("I")
vim.o.expandtab = true
vim.o.shiftwidth = 4
vim.o.softtabstop = -1
vim.o.undofile = true
vim.o.updatetime = 250
vim.o.timeoutlen = 300
vim.o.completeopt = "menu,preview,noselect"

vim.api.nvim_create_autocmd("FileType", {
  desc = "Disable automatic comment wrapping and continuation",
  callback = function()
    vim.opt.formatoptions:remove({ "c", "r", "o" })
  end,
})

-- [[ Highlight on yank ]]
-- See `:help vim.hl.on_yank()`
local highlight_group = vim.api.nvim_create_augroup("YankHighlight", { clear = true })
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    vim.hl.on_yank()
  end,
  group = highlight_group,
  pattern = "*",
})
