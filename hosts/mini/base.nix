{ pkgs, ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.timeout = 3;
  boot.loader.efi.canTouchEfiVariables = true;

  systemd.defaultUnit = "multi-user.target";

  hardware.enableRedistributableFirmware = true;

  networking.networkmanager.enable = true;
  systemd.services.NetworkManager-wait-online.enable = false;

  users.users.adhorodyski = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    shell = pkgs.zsh;
  };
  programs.zsh = {
    enable = true;
    enableGlobalCompInit = false; # Home Manager initializes interactive completion.
  };

  # Lets prebuilt binaries run, e.g. the tree-sitter CLI
  programs.nix-ld.enable = true;

  time.timeZone = "Europe/Warsaw";

  services.journald.settings.Journal.SystemMaxUse = "1G";

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };
}
