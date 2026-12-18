{
  pkgs,
  inputs,
  ...
}: let
  bennu = inputs.bennu.packages.${pkgs.stdenv.hostPlatform.system}.default;
in {
  environment.systemPackages = [bennu];
  systemd.packages = [bennu]; # bennu-search.service, bennu-portal.service
  services.dbus.packages = [bennu];
  # Download Bennu prebuilt instead of compiling it:
  nix.settings.extra-substituters = ["https://bennu.cachix.org"];
  nix.settings.extra-trusted-public-keys = ["bennu.cachix.org-1:E+Sn0e5rPRSzreRVPQ+kCKXRFxL/0mxu3BiD6+FXXAg="];
  # Optional, to offer Bennu as the file chooser (then select it in portals.conf):
  # xdg.portal.extraPortals = [ bennu ];
}
