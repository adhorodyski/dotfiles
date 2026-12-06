{ pkgs, ... }:

{
  # niri Wayland compositor (niri-flake nixos module — provides niri-session,
  # polkit/session integration, and auto-enables niri's Cachix binary cache).
  programs.niri.enable = true;
  # The pinned niri-flake package still uses libdisplay-info 0.2, removed in 26.11.
  programs.niri.package = pkgs.niri;

  services.displayManager.noctalia-greeter.enable = true;

  # Audio.
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Wayland portals (GTK portal works outside GNOME).
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  # GPU (Intel HD 4000 / Mesa — no proprietary driver).
  hardware.graphics.enable = true;

  fonts.packages = [
    pkgs.nerd-fonts.jetbrains-mono
    pkgs.inter
  ];

  # Backend services for Noctalia applets.
  # (NetworkManager is already enabled in modules/nixos/base.nix.)
  hardware.bluetooth.enable = true;
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;

  # Skip compiling Noctalia — use its binary cache.
  nix.settings.extra-substituters = [ "https://noctalia.cachix.org" ];
  nix.settings.extra-trusted-public-keys = [
    "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
  ];
}
