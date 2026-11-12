_: {
  flake.hjemModules.packages-utils = { pkgs, ... }: {
    packages = with pkgs; [
      bat
      direnv
      eza
      dust
      killall
      tmux
      discord
      unrar-free
      vim
      watchman
      wezterm
      wget
    ];
  };
}
