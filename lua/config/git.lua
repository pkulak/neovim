require("gitsigns").setup({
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
    map({ "n", "x" }, "]c", function()
      if vim.wo.diff then
        return vim.cmd.normal({ vim.v.count1 .. "]c", bang = true })
      end
      gs.nav_hunk("next")
    end, { desc = "Jump to next hunk" })

    map({ "n", "x" }, "[c", function()
      if vim.wo.diff then
        return vim.cmd.normal({ vim.v.count1 .. "[c", bang = true })
      end
      gs.nav_hunk("prev")
    end, { desc = "Jump to previous hunk" })

    -- Actions
    -- visual mode
    map("x", "<leader>hs", function()
      gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
    end, { desc = "stage git hunk" })
    map("x", "<leader>hr", function()
      gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
    end, { desc = "reset git hunk" })
    -- normal mode
    map("n", "<leader>gs", gs.stage_hunk, { desc = "stage or unstage git hunk" })
    map("n", "<leader>gr", gs.reset_hunk, { desc = "git reset hunk" })
    map("n", "<leader>gS", gs.stage_buffer, { desc = "git Stage buffer" })
    map("n", "<leader>gu", gs.stage_hunk, { desc = "stage or unstage git hunk" })
    map("n", "<leader>gR", gs.reset_buffer, { desc = "git Reset buffer" })
    map("n", "<leader>gp", gs.preview_hunk, { desc = "preview git hunk in popup" })
    map("n", "<leader>gP", gs.preview_hunk_inline, { desc = "preview git hunk inline" })
    map("n", "<leader>gb", function()
      gs.blame_line({ full = false })
    end, { desc = "git blame line" })
    map("n", "<leader>gd", gs.diffthis, { desc = "git diff against index" })
    map("n", "<leader>gD", function()
      gs.diffthis("HEAD")
    end, { desc = "git diff against last commit" })
    map("n", "<leader>gtb", gs.toggle_current_line_blame, { desc = "toggle git blame line" })

    -- Text object
    map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", { desc = "select git hunk" })
  end,
})
