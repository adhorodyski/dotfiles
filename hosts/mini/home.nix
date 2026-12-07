{ lib, osConfig, pkgs, ... }:

let
  noctaliaConfig = ../../.config/noctalia/config.toml;
in
{
  xdg.configFile."niri/config.kdl".source = ../../.config/niri/config.kdl;
  xdg.configFile."noctalia/config.toml".source = noctaliaConfig;

  home.checks = [
    (pkgs.runCommand "check-noctalia-config" { } ''
      ${lib.getExe osConfig.programs.noctalia.package} config validate ${noctaliaConfig}
      touch "$out"
    '')
  ];
}
