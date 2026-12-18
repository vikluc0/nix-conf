{pkgs, ...}: {
  environment = {
    variables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
    };
    plasma6.excludePackages = with pkgs.kdePackages; [
      konsole
      elisa
      kmail
    ];
  };
}
