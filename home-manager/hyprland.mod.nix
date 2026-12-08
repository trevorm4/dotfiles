_: {
  flake.hjemModules.hyprland = { pkgs, ... }: {
    packages = with pkgs; [
      grim
      hypridle
      hyprlock
      hyprshutdown
      slurp
      swappy
      wl-clipboard
      xclip
    ];
  };
}
