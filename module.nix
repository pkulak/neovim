{ wlib, pkgs, ... }:
{
  imports = [ wlib.wrapperModules.neovim ];

  settings.config_directory = ./.;

  specs.general = with pkgs.vimPlugins; [
    better-escape-nvim
    blink-cmp
    catppuccin-nvim
    colorful-menu-nvim
    conform-nvim
    gitsigns-nvim
    lazydev-nvim
    lualine-nvim
    nvim-lspconfig
    nvim-surround
    nvim-treesitter.withAllGrammars
    nvim-treesitter-textobjects
    oil-nvim
    snacks-nvim
    vim-sleuth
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
    prettier
    ripgrep
    ruff
    rust-analyzer
    rustfmt
    stylua
    ty
    typescript
    vscode-langservers-extracted
  ];
}
