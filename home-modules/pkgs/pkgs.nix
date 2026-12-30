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
            rev = "713a8103236beee7915d65ece7f5e4b1679b65bb";
            hash = "sha256-5PPObKuy78vhXx3nGA1SQgyj6wB4BN/L6gsSbbv0QSM=";
          };
          enable = true;
        };
        "nathant.orbital-weather" = {
          src = pkgs.fetchFromGitHub {
            owner = "Nathant16";
            repo = "serpantinum-orbital-weather";
            rev = "v1.0.0";
            hash = "sha256-gIzQ2Gj+xEoTO9YHap4Pkp9MR9eqImyVFG7Dq7XlIRk=";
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
