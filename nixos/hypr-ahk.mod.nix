_: {
  flake.nixosModules.hypr-ahk = { inputs, ... }: {
    imports = [ inputs.hypr-ahk.nixosModules.default ];

    services.hypr-ahk = {
      enable = true;
      # builtins.path copies the file into a stable store path; a raw relative
      # path can end up pointing into a flake source that later gets GC'd.
      configFile = builtins.path {
        path = ../home-manager/config/hypr-ahk/default.yaml;
        name = "hypr-ahk-default.yaml";
      };
    };
  };
}
