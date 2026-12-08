_: {
  flake.nixosModules.nixpkgs =
    { inputs, ... }:
    {
      nixpkgs.overlays = [
        inputs.llm-agents.overlays.shared-nixpkgs
        (final: prev: {
          hunk = inputs.hunk.packages.${final.system}.hunk;
          luciole = inputs.luciole.packages.${final.system}.default;
          migraine-diary = inputs.migraine-diary.packages.${final.system}.default;
          metrolist = inputs.metrolist.packages.${final.system}.default;
          etor = final.callPackage ../pkgs/etor.nix { };
          pd2-trade = final.callPackage ../pkgs/pd2-trade.nix { };
          sway-ahk = inputs.sway-ahk.packages.${final.stdenv.hostPlatform.system}.default;
          awakened-poe-trade =
            (prev.awakened-poe-trade.override {
              electron = final.electron_43;
            }).overrideAttrs
              (old: {
                version = "3.30.103";
                src = final.fetchurl {
                  url = "https://github.com/SnosMe/awakened-poe-trade/releases/download/v3.30.103/Awakened-PoE-Trade-3.30.103.AppImage";
                  hash = "sha256-8O6uWAjkNuTM224U8tnAST84Pa7GHTNqsUjdY5KbBlI=";
                };
              });
        })
      ];

      nixpkgs.config = {
        allowUnfree = true;
        chromium.enableWideVine = true;
      };
    };
}
