{ ... }: {
  flake.hjemModules.luciole = {
    programs.luciole = {
      enable = true;
    };
  };
}
