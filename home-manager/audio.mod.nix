_: {
  flake.hjemModules.audio = { pkgs, ... }: {
    packages = with pkgs; [
      easyeffects
    ];
  };
}
