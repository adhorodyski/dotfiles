{ lib, pkgs, ... }:

{
  imports = [ ./hardware.nix ];

  networking.hostName = "mini";
  time.timeZone = "Europe/Warsaw";
  system.stateVersion = "26.05";
  zramSwap.enable = true;

  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.timeout = 3;
  boot.loader.efi.canTouchEfiVariables = true;
  systemd.defaultUnit = "multi-user.target";

  hardware.enableRedistributableFirmware = true;
  hardware.bluetooth = {
    enable = true;
    input.General.ClassicBondedOnly = false;
  };

  systemd.targets.sleep.enable = false;
  systemd.targets.suspend.enable = false;
  systemd.targets.hibernate.enable = false;
  systemd.targets.hybrid-sleep.enable = false;

  systemd.services.restore-on-ac-power = {
    description = "Power on when AC power returns";
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = "${pkgs.pciutils}/bin/setpci -s 00:1f.0 0xa4.b=0:1";
    };
  };

  networking.networkmanager.enable = true;
  systemd.services.NetworkManager-wait-online.enable = false;

  services.tailscale = {
    enable = true;
    extraSetFlags = [ "--ssh" ];
  };

  networking.firewall = {
    enable = true;
    allowedUDPPorts = [
      5353   # mDNS (Crucial for phone/accessory discovery)
      19788  # OpenThread Link port (For multi-Border Router sync)
    ];
  };

  # Ensure multicast routing is allowed on the kernel level
  boot.kernel.sysctl = {
    "net.ipv6.conf.all.forwarding" = 1;
    "net.ipv6.conf.wlp2s0b1.accept_ra" = 2;
    "net.ipv6.conf.wlp2s0b1.accept_ra_rt_info_max_plen" = 64;
  };

  nixpkgs.config.allowUnfreePredicate = pkg: lib.getName pkg == "b43-firmware";
  networking.enableB43Firmware = true;
  boot.blacklistedKernelModules = [ "wl" "brcmsmac" "brcmfmac" ];

  services.rex.enable = true;
  virtualisation.docker.enable = true;
  environment.systemPackages = [
    pkgs.docker-compose
    pkgs.restic
  ];

  users.users.adhorodyski = {
    isNormalUser = true;
    extraGroups = [ "docker" "rex" "wheel" "networkmanager" ];
    shell = pkgs.zsh;
  };
  programs.zsh = {
    enable = true;
    enableGlobalCompInit = false; # Home Manager initializes interactive completion.
  };

  # Lets prebuilt binaries run, e.g. the tree-sitter CLI
  programs.nix-ld.enable = true;

  services.journald.settings.Journal.SystemMaxUse = "1G";

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };
}
