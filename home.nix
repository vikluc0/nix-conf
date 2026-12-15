{lib, ...}: {
  imports = [
    ./home-modules/kde/kde.nix
    ./home-modules/home-pkgs.nix
    ./home-modules/theme.nix
  ];
  home.username = "vikluc0";
  home.homeDirectory = "/home/vikluc0";
  home.stateVersion = "26.11";

  xdg.configFile = {
    "p10k.zsh".source = ./dotfiles/p10k.zsh;
    "fastfetch".source = ./dotfiles/fastfetch;
    "hypr".source = ./dotfiles/hypr;
    "superfile".source = ./dotfiles/superfile;
  };

  home.activation.removeOldHmBackups = lib.hm.dag.entryBefore ["checkLinkTargets"] ''
    rm -f "$HOME/.gtkrc-2.0.hm-backup"
  '';
}
