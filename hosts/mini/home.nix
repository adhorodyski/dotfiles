{
  xdg.configFile."niri/config.kdl".source = ../../.config/niri/config.kdl;

  programs.noctalia = {
    enable = true;
    settings = ../../.config/noctalia/config.toml;
  };
}
