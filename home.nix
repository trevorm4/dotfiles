{ inputs, ... }: {
  hjem = {
    extraModules = [
      inputs.luciole.hjemModules.default
      inputs.hjem-rum.hjemModules.hjem-rum
    ];
    users.trevor =
      { lib, ... }:
      let
        baseDir = ./home-manager;
        importHjem =
          name:
          let
            modName = builtins.replaceStrings [ ".mod.nix" ] [ "" ] name;
          in
          (import (baseDir + "/${name}") { }).flake.hjemModules.${modName};
      in
      {
        imports = import ./lib/import-dir.nix {
          dir = baseDir;
          importModule = importHjem;
        };
      };
  };
}
