_: {
  flake.nixosModules.sway-ahk = {
    services.sway-ahk = {
      enable = true;
      # builtins.path copies the file into a stable store path; a raw relative
      # path can end up pointing into a flake source that later gets GC'd.
      configFile = builtins.path {
        path = ../home/config/sway-ahk/default.yaml;
        name = "sway-ahk-default.yaml";
      };
      compositor = "hyprland";
    };
  };
}
