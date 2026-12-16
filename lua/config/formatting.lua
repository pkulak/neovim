require("conform").setup({
  default_format_opts = { lsp_format = "fallback", timeout_ms = 1000 },
  format_on_save = {},
  -- Keep jq's default indentation instead of using the buffer's shiftwidth.
  formatters = { jq = { args = {} } },
  formatters_by_ft = {
    lua = { "stylua" },
    nix = { "nixfmt" },
    python = { "ruff_format" },
    rust = { "rustfmt" },
    go = { "gofmt" },
    javascript = { "prettier" },
    javascriptreact = { "prettier" },
    typescript = { "prettier" },
    typescriptreact = { "prettier" },
  },
})

local function format_as(formatter, syntax)
  return function()
    require("conform").format({ formatters = { formatter }, lsp_format = "never" }, function(err)
      if not err then
        vim.bo.syntax = syntax
      end
    end)
  end
end

local function format()
  require("conform").format()
end

vim.api.nvim_create_user_command("Format", format, { desc = "Format current buffer" })
vim.keymap.set({ "n", "x" }, "<leader>FF", format, { desc = "[F]ormat [F]ile" })
vim.keymap.set("n", "=j", format_as("jq", "json"), { desc = "Format as JSON" })
vim.keymap.set("n", "=x", format_as("xmllint", "xml"), { desc = "Format as XML" })
