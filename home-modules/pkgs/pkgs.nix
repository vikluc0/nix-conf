{
  serpantinum,
  pkgs,
  ...
}: {
  imports = [
    serpantinum.homeManagerModules.default
    ./kitty.nix
    ./zsh.nix
    ./nvim/nvim.nix
    ./btop.nix
  ];

  programs = {
    fzf.enable = true;
    zoxide.enable = true;
    firefox.enable = true;
    libreoffice = {
      enable = true;
      package = pkgs.libreoffice;
    };
    serpantinum = {
      enable = true;
      systemd.enable = false;
      plugins = {
        "eclipsefatima.wireless-battery" = {
          src = pkgs.fetchFromGitHub {
            owner = "eclipseFATIMA";
            repo = "serpantinum-wireless-battery";
            rev = "0075c6f4ca8da95746de7735cb0c3bfb7ee764a3";
            hash = "sha256-5PPObKuy78vhXx3nGA1SQgyj6wB4BN/L6gsSbbv0QSM=";
          };

          enable = true;
        };
      };
    };
    git = {
      enable = true;
      settings = {
        init.defaultBranch = "main";
        safe.directory = "/etc/nixos";
        user = {
          name = "vikluc0";
          email = "viklucdaal@gmail.com";
        };
      };
    };

    ## how to push changes
    ## git add .
    ## git commit -m "change"
    ## git push origin main
  };

  home.packages = with pkgs; [
    hunspell
    hunspellDicts.en_US
    hunspellDicts.nl_NL
  ];
}
