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
      function()
        return vim.lsp.status():gsub("%%", "%%%%")
      end,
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
    lualine_z = { "tabs" },
  },
})
