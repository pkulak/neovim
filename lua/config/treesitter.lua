vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    local buf = args.buf
    local language = vim.treesitter.language.get_lang(args.match)
    if not language or not vim.treesitter.language.add(language) then
      return
    end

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
  end,
})

require("nvim-treesitter-textobjects").setup({
  select = {
    lookahead = true,
    selection_modes = {
      ["@parameter.outer"] = "v", -- charwise
      ["@function.outer"] = "V", -- linewise
    },
    include_surrounding_whitespace = false,
  },
})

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
vim.keymap.set({ "x", "o" }, "as", function()
  require("nvim-treesitter-textobjects.select").select_textobject("@local.scope", "locals")
end)
