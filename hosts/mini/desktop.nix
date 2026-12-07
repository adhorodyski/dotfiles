{ pkgs, ... }:

{
  programs.niri = {
    enable = true;
    useNautilus = false; # Use the GTK file chooser without installing Nautilus.
  };

  # Keep the graphical authentication agent previously provided by niri-flake.
  systemd.user.services.niri-polkit = {
    description = "PolicyKit authentication agent for Niri";
    wantedBy = [ "niri.service" ];
    after = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.kdePackages.polkit-kde-agent-1}/libexec/polkit-kde-authentication-agent-1";
      Restart = "on-failure";
      RestartSec = 1;
    };
  };

  services.displayManager.noctalia-greeter.enable = true;

  # Audio.
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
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
