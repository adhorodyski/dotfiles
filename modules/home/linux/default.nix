{ pkgs, ... }:

{
  xdg.configFile."niri/config.kdl".source = ../../../.config/niri/config.kdl;

  programs.noctalia = {
    enable = true;
    settings = ./../../../.config/noctalia/config.toml;
  };

  # GL override for Intel HD 4000 (reports 4.2; Ghostty needs 4.3).
  programs.ghostty = {
    enable = true;
    package = pkgs.symlinkJoin {
      name = "ghostty-gl43";
      paths = [ pkgs.ghostty ];
      nativeBuildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/ghostty \
          --set MESA_GL_VERSION_OVERRIDE 4.3 \
          --set MESA_GLSL_VERSION_OVERRIDE 430
      '';
    };
  };
}
