_: {
  flake.hjemModules.starship = {
    rum.programs.starship = {
      enable = true;
      integrations = {
        fish.enable = true;
        zsh.enable = true;
      };
      settings = {
        format = "$directory$character";
      };
    };
  };
}
