{ inputs, ... }:
let
  baseDir = ./nixos;
  importNixos =
    name:
    let
      modName = builtins.replaceStrings [ ".mod.nix" ] [ "" ] name;
    in
    (import (baseDir + "/${name}") { }).flake.nixosModules.${modName};
in
{
  imports = [
    ./home.nix
  ]
  ++ import ./lib/import-dir.nix {
    dir = baseDir;
    importModule = importNixos;
  };
}
