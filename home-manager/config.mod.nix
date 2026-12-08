_: {
  flake.hjemModules.config = { ... }: {
    files.".agents/skills".source = ./config/skills;

    xdg.config.files = {
      "hypr".source = ./config/hypr;
      "nvim".source = ./config/nvim;
      "hypr-ahk".source = ./config/hypr-ahk;
      "wezterm".source = ./config/wezterm;
      "zellij".source = ./config/zellij;
    };
  };
}
