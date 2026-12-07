{ pkgs, ... }:

{
  home.packages = with pkgs; [
    neovim
    # C compiler for nvim-treesitter parsers
    gcc
    ripgrep
    gnupg
    gh
    fnm
  ];

  home.sessionVariables.EDITOR = "nvim";
}
