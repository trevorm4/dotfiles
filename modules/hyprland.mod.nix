_: {
  flake.nixosModules.hyprland = {
    # nixpkgs-unstable carries the latest upstream release (0.56.2).
    programs.hyprland = {
      enable = true;
      # Plain session like sway (no uwsm); systemd env import is handled
      # by hyprland.lua on startup.
      withUWSM = false;
    };

    # Session target so units bound to graphical-session.target (e.g.
    # xdg-desktop-portal, which has Requisite=graphical-session.target)
    # can start. Started by hyprland.lua on compositor start.
    systemd.user.targets.hyprland-session = {
      description = "Hyprland compositor session";
      documentation = [ "man:systemd.special(7)" ];
      bindsTo = [ "graphical-session.target" ];
      wants = [ "graphical-session-pre.target" ];
      after = [ "graphical-session-pre.target" ];
    };
  };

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
