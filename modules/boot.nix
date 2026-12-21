{
  pkgs,
  config,
  ...
}: {
  boot = {
    loader = {
      grub = {
        enable = true;
        efiSupport = true;
        device = "nodev";
        useOSProber = true;
      };

      efi = {
        canTouchEfiVariables = true;
        efiSysMountPoint = "/boot";
      };
    };

    kernelPackages = pkgs.linuxPackages_zen;

    initrd.kernelModules = [
      "nvidia"
      "nvidia_modeset"
      "nvidia_uvm"
      "nvidia_drm"
    ];

    kernelParams = ["nvidia-drm.fbdev=1"];

    kernelModules = ["i2c-dev" "i2c-piix4" "ddcci" "ddcci_backlight"];

    extraModulePackages = [config.boot.kernelPackages.ddcci-driver];

    supportedFilesystems = {
      btrfs = true;
      exfat = true;
      ntfs = true;
    };
  };
}
