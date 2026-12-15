vim.loader.enable() -- <- bytecode caching

-- Disable termsync when launched as a subprocess editor to avoid
-- "Did not detect DSR response" warnings
if vim.env.MATUI_EDITOR or vim.env.GIT_EDITOR or vim.env.SUDO_EDITOR or vim.env.JJ_EDITOR then
  vim.o.termsync = false
end

vim.g.mapleader = " "
vim.g.maplocalleader = " "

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
    nmap("gr", function()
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

    vim.api.nvim_buf_create_user_command(bufnr, "Format", function(_)
      vim.lsp.buf.format()
    end, { desc = "Format current buffer with LSP" })
  end,
})

-- [[ Setting options ]]
-- See `:help vim.o`
-- NOTE: You can change these options as you wish!

vim.o.background = "dark"

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Set highlight on search
vim.opt.hlsearch = true
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Preview substitutions live, as you type!
vim.opt.inccommand = "split"

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 10

-- Make line numbers default
vim.wo.number = true

-- Enable mouse mode
vim.o.mouse = "a"

-- Indent
-- vim.o.smarttab = true
vim.opt.cpoptions:append("I")
vim.o.expandtab = true
-- vim.o.smartindent = true
-- vim.o.autoindent = true
-- vim.o.tabstop = 4
-- vim.o.softtabstop = 4
-- vim.o.shiftwidth = 4

-- stops line wrapping from being confusing
vim.o.breakindent = true

-- Wrap at word boundaries instead of mid-word
vim.o.linebreak = true

-- Save undo history
vim.o.undofile = true

-- Case-insensitive searching UNLESS \C or capital in search
vim.o.ignorecase = true
vim.o.smartcase = true

-- Keep signcolumn on by default
vim.wo.signcolumn = "yes"
vim.wo.relativenumber = true

-- Decrease update time
vim.o.updatetime = 250
vim.o.timeoutlen = 300

-- Set completeopt to have a better completion experience
vim.o.completeopt = "menu,preview,noselect"

-- NOTE: You should make sure your terminal supports this
vim.o.termguicolors = true

-- [[ Disable auto comment on enter ]]
-- See :help formatoptions
vim.api.nvim_create_autocmd("FileType", {
  desc = "remove formatoptions",
  callback = function()
    vim.opt.formatoptions:remove({ "c", "r", "o" })
  end,
})

-- [[ Highlight on yank ]]
-- See `:help vim.highlight.on_yank()`
local highlight_group = vim.api.nvim_create_augroup("YankHighlight", { clear = true })
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    vim.highlight.on_yank()
  end,
  group = highlight_group,
  pattern = "*",
})

vim.g.netrw_liststyle = 0
vim.g.netrw_banner = 0

-- [[ Basic Keymaps ]]

-- Keymaps for better default experience
-- See `:help vim.keymap.set()`
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Moves Line Down" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Moves Line Up" })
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

-- Diagnostic keymaps
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Open floating diagnostic message" })
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostics list" })

-- Buffer formatting utilities
local function format_as(formatter, syntax)
  return function()
    require("conform").format({ formatters = { formatter } }, function(err)
      if not err then
        vim.bo.syntax = syntax
      end
    end)
  end
end

vim.keymap.set("n", "=s", ":%sort<CR>", { silent = true, desc = "Sort" })

-- kickstart.nvim starts you with this.
-- But it constantly clobbers your system clipboard whenever you delete anything.
-- It syncs clipboard between OS and Neovim.
--  See `:help 'clipboard'`
-- vim.o.clipboard = 'unnamedplus'

-- You should instead use these keybindings so that they are still easy to use, but dont conflict
vim.keymap.set({ "v", "x", "n" }, "<leader>y", '"+y', { noremap = true, silent = true, desc = "Yank to clipboard" })
vim.keymap.set("n", "<leader>Y", '"+yy', { silent = true, desc = "Yank line to clipboard" })
vim.keymap.set("x", "<leader>Y", '"+Y', { silent = true, desc = "Yank lines to clipboard" })
vim.keymap.set({ "n", "v", "x" }, "<leader>p", '"+p', { noremap = true, silent = true, desc = "Paste from clipboard" })

vim.cmd.colorscheme("catppuccin-mocha")
vim.cmd([[hi LineNr guifg=#bb9af7]])

require("oil").setup({
  default_file_explorer = true,
})
vim.keymap.set("n", "-", "<cmd>Oil<CR>", { desc = "Open parent directory" })

vim.api.nvim_set_hl(0, "MySnacksIndent", { fg = "#32a88f" })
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
      -- enabled = true,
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
vim.keymap.set("n", "<leader>sf", function()
  Snacks.picker.smart()
end, { desc = "Smart Find Files" })
vim.keymap.set("n", "<leader><leader>s", function()
  Snacks.picker.buffers()
end, { desc = "Search Buffers" })
-- find
vim.keymap.set("n", "<leader>ff", function()
  Snacks.picker.files()
end, { desc = "Find Files" })
vim.keymap.set("n", "<leader>fg", function()
  Snacks.picker.git_files()
end, { desc = "Find Git Files" })
-- Grep
vim.keymap.set("n", "<leader>sB", function()
  Snacks.picker.grep_buffers()
end, { desc = "Grep Open Buffers" })
vim.keymap.set("n", "<leader>sg", function()
  Snacks.picker.grep()
end, { desc = "Grep" })
vim.keymap.set({ "n", "x" }, "<leader>sw", function()
  Snacks.picker.grep_word()
end, { desc = "Visual selection or ord" })
-- search
vim.keymap.set("n", "<leader>sb", function()
  Snacks.picker.lines()
end, { desc = "Buffer Lines" })
vim.keymap.set("n", "<leader>sd", function()
  Snacks.picker.diagnostics()
end, { desc = "Diagnostics" })
vim.keymap.set("n", "<leader>sD", function()
  Snacks.picker.diagnostics_buffer()
end, { desc = "Buffer Diagnostics" })
vim.keymap.set("n", "<leader>sh", function()
  Snacks.picker.help()
end, { desc = "Help Pages" })
vim.keymap.set("n", "<leader>sj", function()
  Snacks.picker.jumps()
end, { desc = "Jumps" })
vim.keymap.set("n", "<leader>sk", function()
  Snacks.picker.keymaps()
end, { desc = "Keymaps" })
vim.keymap.set("n", "<leader>sl", function()
  Snacks.picker.loclist()
end, { desc = "Location List" })
vim.keymap.set("n", "<leader>sm", function()
  Snacks.picker.marks()
end, { desc = "Marks" })
vim.keymap.set("n", "<leader>sM", function()
  Snacks.picker.man()
end, { desc = "Man Pages" })
vim.keymap.set("n", "<leader>sq", function()
  Snacks.picker.qflist()
end, { desc = "Quickfix List" })
vim.keymap.set("n", "<leader>sR", function()
  Snacks.picker.resume()
end, { desc = "Resume" })
vim.keymap.set("n", "<leader>su", function()
  Snacks.picker.undo()
end, { desc = "Undo History" })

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

-- Start language servers after the first redraw, including Harper for short messages.
vim.api.nvim_create_autocmd("VimEnter", {
  once = true,
  callback = vim.schedule_wrap(function()
    vim.lsp.enable({ "lua_ls", "nixd", "harper_ls", "gopls" })
  end),
})

vim.g.rustaceanvim = {
  server = {
    default_settings = {
      ["rust-analyzer"] = {
        check = { command = "clippy" },
        inlayHints = {
          bindingModeHints = { enable = true },
          closureCaptureHints = { enable = true },
        },
      },
    },
  },
}

---@param buf integer
---@param language string
local function treesitter_try_attach(buf, language)
  -- check if parser exists and load it
  if not vim.treesitter.language.add(language) then
    return false
  end
  -- enables syntax highlighting and other treesitter features
  vim.treesitter.start(buf, language)

  if vim.treesitter.query.get(language, "folds") then
    for _, win in ipairs(vim.fn.win_findbuf(buf)) do
      local opts = vim.wo[win][0]
      opts.foldexpr = "v:lua.vim.treesitter.foldexpr()"
      opts.foldmethod = "expr"
      opts.foldlevel = 99
    end
  end

  if vim.treesitter.query.get(language, "indents") then
    vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end

  return true
end

local installable_parsers = require("nvim-treesitter").get_available()
vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    local buf, filetype = args.buf, args.match
    local language = vim.treesitter.language.get_lang(filetype)
    if not language then
      return
    end

    if not treesitter_try_attach(buf, language) then
      if vim.tbl_contains(installable_parsers, language) then
        -- not already installed, so try to install them via nvim-treesitter if possible
        require("nvim-treesitter").install(language):await(function()
          treesitter_try_attach(buf, language)
        end)
      end
    end
  end,
})

require("nvim-treesitter-textobjects").setup({
  select = {
    -- Automatically jump forward to textobj, similar to targets.vim
    lookahead = true,
    -- You can choose the select mode (default is charwise 'v')
    --
    -- Can also be a function which gets passed a table with the keys
    -- * query_string: eg '@function.inner'
    -- * method: eg 'v' or 'o'
    -- and should return the mode ('v', 'V', or '<c-v>') or a table
    -- mapping query_strings to modes.
    selection_modes = {
      ["@parameter.outer"] = "v", -- charwise
      ["@function.outer"] = "V", -- linewise
      -- ['@class.outer'] = '<c-v>', -- blockwise
    },
    -- If you set this to `true` (default is `false`) then any textobject is
    -- extended to include preceding or succeeding whitespace. Succeeding
    -- whitespace has priority in order to act similarly to eg the built-in
    -- `ap`.
    --
    -- Can also be a function which gets passed a table with the keys
    -- * query_string: eg '@function.inner'
    -- * selection_mode: eg 'v'
    -- and should return true of false
    include_surrounding_whitespace = false,
  },
})

-- keymaps
-- You can use the capture groups defined in `textobjects.scm`
vim.keymap.set({ "x", "o" }, "am", function()
  require("nvim-treesitter-textobjects.select").select_textobject("@function.outer", "textobjects")
end)
vim.keymap.set({ "x", "o" }, "im", function()
  require("nvim-treesitter-textobjects.select").select_textobject("@function.inner", "textobjects")
end)
vim.keymap.set({ "x", "o" }, "ac", function()
  require("nvim-treesitter-textobjects.select").select_textobject("@class.outer", "textobjects")
end)
vim.keymap.set({ "x", "o" }, "ic", function()
  require("nvim-treesitter-textobjects.select").select_textobject("@class.inner", "textobjects")
end)
-- You can also use captures from other query groups like `locals.scm`
vim.keymap.set({ "x", "o" }, "as", function()
  require("nvim-treesitter-textobjects.select").select_textobject("@local.scope", "locals")
end)

require("conform").setup({
  format_on_save = { lsp_fallback = true, timeout_ms = 1000 },
  -- Keep jq's default indentation instead of using the buffer's shiftwidth.
  formatters = { jq = { args = {} } },
  formatters_by_ft = {
    lua = { "stylua" },
    nix = { "nixfmt" },
    rust = { "rustfmt" },
    go = { "gofmt" },
  },
})

vim.keymap.set({ "n", "x" }, "<leader>FF", function()
  require("conform").format({ lsp_fallback = true, timeout_ms = 1000 })
end, { desc = "[F]ormat [F]ile" })
vim.keymap.set("n", "=j", format_as("jq", "json"), { desc = "Format as JSON" })
vim.keymap.set("n", "=x", format_as("xmllint", "xml"), { desc = "Format as XML" })

require("lint").linters_by_ft = {
  -- NOTE: download some linters
  -- and configure them here
  -- markdown = {'vale',},
  -- javascript = { 'eslint' },
  -- typescript = { 'eslint' },
}

vim.api.nvim_create_autocmd({ "BufWritePost" }, {
  callback = function()
    require("lint").try_lint()
  end,
})

vim.g.startuptime_event_width = 0
vim.g.startuptime_tries = 10
vim.g.startuptime_exe_path = require(vim.g.nix_info_plugin_name)(vim.v.progpath, "progpath")

-- Let Neovim handle pending input before setting up the rest of the UI.
local function setup_ui()
  require("blink.cmp").setup({
    -- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
    -- See :h blink-cmp-config-keymap for configuring keymaps
    keymap = {
      preset = "enter",
    },
    cmdline = {
      enabled = true,
      completion = {
        menu = {
          auto_show = true,
        },
      },
      sources = function()
        local type = vim.fn.getcmdtype()
        -- Search forward and backward
        if type == "/" or type == "?" then
          return { "buffer" }
        end
        -- Commands
        if type == ":" or type == "@" then
          return { "cmdline", "cmp_cmdline" }
        end
        return {}
      end,
    },
    fuzzy = {
      implementation = "lua",
      sorts = {
        "exact",
        -- defaults
        "score",
        "sort_text",
      },
    },
    signature = {
      enabled = true,
      window = {
        show_documentation = true,
      },
    },
    completion = {
      menu = {
        draw = {
          treesitter = { "lsp" },
          components = {
            label = {
              text = function(ctx)
                return require("colorful-menu").blink_components_text(ctx)
              end,
              highlight = function(ctx)
                return require("colorful-menu").blink_components_highlight(ctx)
              end,
            },
          },
        },
      },
      documentation = {
        auto_show = true,
      },
    },
    sources = {
      default = { "lsp", "path", "buffer", "omni" },
      providers = {
        path = {
          score_offset = 50,
        },
        lsp = {
          score_offset = 40,
        },
        cmp_cmdline = {
          name = "cmp_cmdline",
          module = "blink.compat.source",
          score_offset = -100,
          opts = {
            cmp_name = "cmdline",
          },
        },
      },
    },
  })

  require("nvim-surround").setup()

  require("fidget").setup({})

  require("lualine").setup({
    options = {
      icons_enabled = false,
      theme = "catppuccin-mocha",
      component_separators = "|",
      section_separators = "",
    },
    sections = {
      lualine_c = {
        { "filename", path = 1 },
      },
    },
    inactive_sections = {
      lualine_c = {
        { "filename", path = 3 },
      },
      lualine_x = { "filetype" },
    },
    tabline = {
      lualine_a = { "buffers" },
      -- if you use lualine-lsp-progress, I have mine here instead of fidget
      -- lualine_b = { 'lsp_progress', },
      lualine_z = { "tabs" },
    },
  })

  require("gitsigns").setup({
    -- See `:help gitsigns.txt`
    signs = {
      add = { text = "+" },
      change = { text = "~" },
      delete = { text = "_" },
      topdelete = { text = "‾" },
      changedelete = { text = "~" },
    },
    on_attach = function(bufnr)
      local gs = package.loaded.gitsigns

      local function map(mode, l, r, opts)
        opts = opts or {}
        opts.buffer = bufnr
        vim.keymap.set(mode, l, r, opts)
      end

      -- Navigation
      map({ "n", "v" }, "]c", function()
        if vim.wo.diff then
          return "]c"
        end
        vim.schedule(function()
          gs.next_hunk()
        end)
        return "<Ignore>"
      end, { expr = true, desc = "Jump to next hunk" })

      map({ "n", "v" }, "[c", function()
        if vim.wo.diff then
          return "[c"
        end
        vim.schedule(function()
          gs.prev_hunk()
        end)
        return "<Ignore>"
      end, { expr = true, desc = "Jump to previous hunk" })

      -- Actions
      -- visual mode
      map("v", "<leader>hs", function()
        gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
      end, { desc = "stage git hunk" })
      map("v", "<leader>hr", function()
        gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
      end, { desc = "reset git hunk" })
      -- normal mode
      map("n", "<leader>gs", gs.stage_hunk, { desc = "git stage hunk" })
      map("n", "<leader>gr", gs.reset_hunk, { desc = "git reset hunk" })
      map("n", "<leader>gS", gs.stage_buffer, { desc = "git Stage buffer" })
      map("n", "<leader>gu", gs.undo_stage_hunk, { desc = "undo stage hunk" })
      map("n", "<leader>gR", gs.reset_buffer, { desc = "git Reset buffer" })
      map("n", "<leader>gp", gs.preview_hunk, { desc = "preview git hunk" })
      map("n", "<leader>gb", function()
        gs.blame_line({ full = false })
      end, { desc = "git blame line" })
      map("n", "<leader>gd", gs.diffthis, { desc = "git diff against index" })
      map("n", "<leader>gD", function()
        gs.diffthis("HEAD")
      end, { desc = "git diff against last commit" })

      -- Toggles
      map("n", "<leader>gtb", gs.toggle_current_line_blame, { desc = "toggle git blame line" })
      map("n", "<leader>gtd", gs.toggle_deleted, { desc = "toggle git show deleted" })

      -- Text object
      map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", { desc = "select git hunk" })
    end,
  })
  vim.cmd([[hi GitSignsAdd guifg=#04de21]])
  vim.cmd([[hi GitSignsChange guifg=#83fce6]])
  vim.cmd([[hi GitSignsDelete guifg=#fa2525]])

  require("which-key").setup({})
  require("which-key").add({
    { "<leader><leader>", group = "buffer commands" },
    { "<leader><leader>_", hidden = true },
    { "<leader>c", group = "[c]ode" },
    { "<leader>c_", hidden = true },
    { "<leader>d", group = "[d]ocument" },
    { "<leader>d_", hidden = true },
    { "<leader>g", group = "[g]it" },
    { "<leader>g_", hidden = true },
    { "<leader>m", group = "[m]arkdown" },
    { "<leader>m_", hidden = true },
    { "<leader>r", group = "[r]ename" },
    { "<leader>r_", hidden = true },
    { "<leader>s", group = "[s]earch" },
    { "<leader>s_", hidden = true },
    { "<leader>t", group = "[t]oggles" },
    { "<leader>t_", hidden = true },
    { "<leader>w", group = "[w]orkspace" },
    { "<leader>w_", hidden = true },
  })
end

vim.api.nvim_create_autocmd("UIEnter", {
  once = true,
  callback = vim.schedule_wrap(setup_ui),
})
