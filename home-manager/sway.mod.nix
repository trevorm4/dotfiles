_: {
  flake.hjemModules.sway = { pkgs, ... }: {
    packages = with pkgs; [
      grim
      slurp
      swappy
      swayidle
      swaylock
      wl-clipboard
      xclip
    ];
  };
}
