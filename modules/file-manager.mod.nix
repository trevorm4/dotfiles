_: {
  flake.nixosModules.file-manager = {
    services.udisks2.enable = true;
  };
}
