vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp_keymaps", { clear = true }),
  callback = function(args)
    local bufnr = args.buf
    local nmap = function(keys, func, desc)
      if desc then
        desc = "LSP: " .. desc
      end
      vim.keymap.set("n", keys, func, { buffer = bufnr, desc = desc })
    end

    nmap("<leader>rn", vim.lsp.buf.rename, "[R]e[n]ame")
    nmap("<leader>la", vim.lsp.buf.code_action, "[L]SP [A]ction")
    nmap("gd", vim.lsp.buf.definition, "[G]oto [D]efinition")
    nmap("<leader>D", vim.lsp.buf.type_definition, "Type [D]efinition")
    nmap("grr", function()
      Snacks.picker.lsp_references()
    end, "[G]oto [R]eferences")
    nmap("gI", function()
      Snacks.picker.lsp_implementations()
    end, "[G]oto [I]mplementation")
    nmap("<leader>ds", function()
      Snacks.picker.lsp_symbols()
    end, "[D]ocument [S]ymbols")
    nmap("<leader>ws", function()
      Snacks.picker.lsp_workspace_symbols()
    end, "[W]orkspace [S]ymbols")

    nmap("<C-k>", vim.lsp.buf.signature_help, "Signature Documentation")

    nmap("gD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")
    nmap("<leader>wa", vim.lsp.buf.add_workspace_folder, "[W]orkspace [A]dd Folder")
    nmap("<leader>wr", vim.lsp.buf.remove_workspace_folder, "[W]orkspace [R]emove Folder")
    nmap("<leader>wl", function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, "[W]orkspace [L]ist Folders")
  end,
})

require("lazydev").setup({})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      signatureHelp = { enabled = true },
      diagnostics = {
        globals = { "vim" },
        disable = { "missing-fields" },
      },
    },
  },
})

vim.lsp.config("nixd", {
  settings = {
    nixd = {
      nixpkgs = {
        expr = [[import <nixpkgs> {}]],
      },
      options = {},
      formatting = {
        command = { "nixfmt" },
      },
      diagnostic = {
        suppress = {
          "sema-escaping-with",
        },
      },
    },
  },
})

vim.lsp.config("harper_ls", {
  filetypes = { "markdown", "text", "jjdescription" },
  settings = { ["harper-ls"] = vim.empty_dict() },
})

vim.lsp.config("gopls", {
  settings = {
    gopls = {
      analyses = {
        unusedparams = true,
      },
      staticcheck = true,
    },
  },
})

vim.lsp.config("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      check = { command = "clippy" },
      inlayHints = {
        bindingModeHints = { enable = true },
        closureCaptureHints = { enable = true },
      },
    },
  },
})

-- Start language servers after the first redraw, including Harper for short messages.
vim.api.nvim_create_autocmd("VimEnter", {
  once = true,
  callback = vim.schedule_wrap(function()
    vim.lsp.enable({ "lua_ls", "nixd", "harper_ls", "gopls", "rust_analyzer", "tsc", "eslint", "ty", "ruff" })
  end),
})
