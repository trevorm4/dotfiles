_: {
  flake.nixosModules.xdg = { pkgs, lib, ... }: {
    security.rtkit.enable = true;

    xdg.portal = {
      enable = true;
      extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
      config = {
        sway.default = lib.mkForce "wlr;gtk";
        # Route Hyprland sessions to the hyprland backend (installed by
        # programs.hyprland) so screen/window sharing uses the Hyprland
        # picker; gtk stays as fallback for file choosers etc.
        hyprland = {
          default = "hyprland;gtk";
          "org.freedesktop.impl.portal.ScreenCast" = "hyprland";
          "org.freedesktop.impl.portal.Screenshot" = "hyprland";
        };
      };
    };

    xdg.portal.wlr = {
      enable = true;
      settings = {
        screencast = {
          chooser_cmd = "${pkgs.slurp}/bin/slurp -f 'Monitor: %o' -or";
          chooser_type = "simple";
        };
      };
    };
  };
}
