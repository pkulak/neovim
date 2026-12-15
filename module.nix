{ wlib, pkgs, ... }:
{
  imports = [ wlib.wrapperModules.neovim ];

  settings.config_directory = ./.;

  specs.general = with pkgs.vimPlugins; [
    better-escape-nvim
    blink-cmp
    blink-compat
    catppuccin-nvim
    cmp-cmdline
    colorful-menu-nvim
    conform-nvim
    fidget-nvim
    gitsigns-nvim
    lazydev-nvim
    lualine-nvim
    nvim-lint
    nvim-lspconfig
    nvim-surround
    nvim-treesitter.withAllGrammars
    nvim-treesitter-textobjects
    oil-nvim
    rustaceanvim
    snacks-nvim
    vim-sleuth
    vim-startuptime
    which-key-nvim
  ];

  runtimePkgs = with pkgs; [
    git
    go
    gopls
    harper
    jq
    libxml2
    lua-language-server
    nixd
    nixfmt
    ripgrep
    rust-analyzer
    rustfmt
    stylua
    tree-sitter
  ];
}
