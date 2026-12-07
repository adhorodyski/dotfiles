{ pkgs, ... }:

{
  homebrew = {
    enable = true;
    onActivation.cleanup = "zap";
    brews = [ "cocoapods" "rbenv" "watchman" ];
    casks = [ "ghostty" ];
  };

  fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];

  programs.zsh = {
    enable = true;
    enableGlobalCompInit = false; # Home Manager initializes interactive completion.
  };

  users.users.adhorodyski.home = "/Users/adhorodyski";

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.primaryUser = "adhorodyski";
  system.stateVersion = 6;
}
