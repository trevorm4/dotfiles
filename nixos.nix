{ inputs, ... }:
let
  importModule =
    name: dir:
    (import (dir + "/${name}") { })
    .flake.nixosModules.${builtins.replaceStrings [ ".mod.nix" ] [ "" ] name};

  importDir =
    dir:
    builtins.map (name: importModule name dir) (
      builtins.filter (f: builtins.match ".*\\.mod\\.nix" f != null) (
        builtins.attrNames (builtins.readDir dir)
      )
    );

  importHjemDir =
    dir:
    builtins.filter (x: x != null) (
      builtins.map
        (
          name:
          let
            mod = import (dir + "/${name}") { };
            modName = builtins.replaceStrings [ ".mod.nix" ] [ "" ] name;
          in
          if mod ? flake.hjemModules && builtins.hasAttr modName mod.flake.hjemModules then
            mod.flake.hjemModules.${modName}
          else
            null
        )
        (
          builtins.filter (f: builtins.match ".*\\.mod\\.nix" f != null) (
            builtins.attrNames (builtins.readDir dir)
          )
        )
    );
in
{
  imports = [ inputs.sway-ahk.nixosModules.default ] ++ importDir ./modules;

  nixpkgs.overlays = [
    inputs.llm-agents.overlays.shared-nixpkgs
    (final: prev: {
      hunk = inputs.hunk.packages.${final.system}.hunk;
      luciole = inputs.luciole.packages.${final.system}.default;
      migraine-diary = inputs.migraine-diary.packages.${final.system}.default;
      metrolist = inputs.metrolist.packages.${final.system}.default;
      etor = final.callPackage ./pkgs/etor.nix { };
      pd2-trade = final.callPackage ./pkgs/pd2-trade.nix { };
      sway-ahk = inputs.sway-ahk.packages.${final.stdenv.hostPlatform.system}.default;
      # APT is built against Electron 40's synchronous clipboard API, but
      # nixpkgs wraps it with Electron 45, where readText/writeText are async
      # -- this silently breaks every price check. Electron 43 is still
      # supported and has the old sync API. Also bump the upstream AppImage
      # to the latest release (nixpkgs still pins 3.29.108).
      awakened-poe-trade = (prev.awakened-poe-trade.override {
        electron = final.electron_43;
      }).overrideAttrs (old: {
        version = "3.30.102";
        src = final.fetchurl {
          url = "https://github.com/SnosMe/awakened-poe-trade/releases/download/v3.30.102/Awakened-PoE-Trade-3.30.102.AppImage";
          hash = "sha256-h/hTWuuvFvHX+lvFSWc8rAd5Eeylp3eZBDzWkWu7zGM=";
        };
      });
    })
  ];

  hjem.users.trevor = {
    imports = [
      inputs.luciole.hjemModules.default
      inputs.hjem-rum.hjemModules.hjem-rum
      ./home.nix
    ]
    ++ importHjemDir ./modules;

    programs.luciole = {
      enable = true;
      settings.browser.terminal_command = "wezterm";
    };
  };

  time.timeZone = "America/Los_Angeles";
  system.stateVersion = "26.05";
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nixpkgs.config = {
    allowUnfree = true;
    chromium.enableWideVine = true;
  };
}
