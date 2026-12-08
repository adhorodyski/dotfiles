{ lib, pkgs, ... }:

{
  imports = [ ./hardware.nix ];

  # Host identity
  networking.hostName = "mini";
  time.timeZone = "Europe/Warsaw";
  system.stateVersion = "26.05";

  # Boot and power
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.timeout = 3;
  boot.loader.efi.canTouchEfiVariables = true;
  systemd.defaultUnit = "multi-user.target";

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

  # Hardware and memory
  hardware.enableRedistributableFirmware = true;
  hardware.bluetooth = {
    enable = true;
    input.General.ClassicBondedOnly = false;
  };
  zramSwap.enable = true;

  # Networking and remote access
  networking.networkmanager.enable = true;
  systemd.services.NetworkManager-wait-online.enable = false;

  nixpkgs.config.allowUnfreePredicate = pkg: lib.getName pkg == "b43-firmware";
  networking.enableB43Firmware = true;
  boot.blacklistedKernelModules = [ "wl" "brcmsmac" "brcmfmac" ];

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

  services.tailscale = {
    enable = true;
    extraSetFlags = [ "--ssh" ];
  };

  # Server services and tools
  services.rex.enable = true;
  virtualisation.docker.enable = true;
  environment.systemPackages = [
    pkgs.docker-compose
    pkgs.restic
  ];

  # Admin account and CLI compatibility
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

  # Nix and log retention
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };
  services.journald.settings.Journal.SystemMaxUse = "1G";
}
