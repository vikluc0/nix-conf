{...}: {
  imports = [
    ./hardware-configuration.nix
    ./modules/pkgs.nix
    ./modules/boot.nix
    ./modules/gpu.nix
    ./modules/services.nix
    ./modules/nix.nix
    ./modules/system.nix
    ./modules/desktop.nix
    ./modules/users.nix
    ./modules/env.nix
    ./modules/virt.nix
    ./modules/clamav.nix
    ./modules/ddcci-backlight.nix
    ./modules/exlcude.nix
    ./modules/bennu.nix
  ];

  system.stateVersion = "26.11";
}
