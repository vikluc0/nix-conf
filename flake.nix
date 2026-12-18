{
  description = "Nixos flake";

  outputs = inputs: let
    pins = import ./.tack;
    inherit
      (pins)
      nixpkgs
      nixpkgs-unstable
      home-manager
      plasma-manager
      nix-flatpak
      nixos-splash-plasma6
      serpantinum
      nvf
      bedrock-on-linux
      ;
  in {
    nixosConfigurations.VirusPC = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {
        inherit inputs;
        inherit nixos-splash-plasma6;
        inherit serpantinum;
        inherit bedrock-on-linux;
        pkgs-unstable = import nixpkgs-unstable {
          system = "x86_64-linux";
          config.allowUnfree = true;
        };
      };
      modules = [
        ./configuration.nix
        nix-flatpak.nixosModules.nix-flatpak
        home-manager.nixosModules.home-manager
        serpantinum.nixosModules.default
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.vikluc0 = {
              imports = [
                ./home.nix
                plasma-manager.homeModules.plasma-manager
                nvf.homeModules.default
              ];
            };
            backupFileExtension = "hm-backup";
            extraSpecialArgs = {
              inherit nixos-splash-plasma6;
              inherit serpantinum;
              pkgs-unstable = import nixpkgs-unstable {
                system = "x86_64-linux";
                config.allowUnfree = true;
              };
            };
          };
        }
      ];
    };
  };
}
