_: {
  flake.nixosModules.system = {
    services.displayManager.sddm = {
      enable = true;
      wayland.enable = false;
      settings = {
        General = {
          HaltCommand = "/run/current-system/sw/bin/systemctl poweroff";
          RebootCommand = "/run/current-system/sw/bin/systemctl reboot";
        };
      };
    };

    services.xserver.enable = true;

    services.journald.storage = "persistent";

    time.timeZone = "America/Los_Angeles";
    system.stateVersion = "26.05";
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };
}
