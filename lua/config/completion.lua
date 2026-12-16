require("blink.cmp").setup({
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
        return { "cmdline" }
      end
      return {}
    end,
  },
  fuzzy = {
    sorts = {
      "exact",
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
    },
  },
})
