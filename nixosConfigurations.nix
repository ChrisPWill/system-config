mkPkgs inputs @ {
  nixpkgs,
  home-manager,
  ...
}: let
  theme = import ./utils/theme.nix;
  mkNixosConf = {
    system,
    hostname,
    stateVersion,
  }:
    let 
      pkgs = mkPkgs system;
    in nixpkgs.lib.nixosSystem {
      inherit system pkgs;
      specialArgs = {
        inherit inputs theme pkgs;
      };
      modules = [
        ./hosts/${hostname}
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.cwilliams = import ./users/cwilliams/home.nix;
            extraSpecialArgs = { inherit inputs theme pkgs; };
          };
        }
      ];
    };
in {
  personal-pc-x64linux = mkNixosConf {
    system = "x86_64-linux";
    hostname = "personal-pc-x64linux";
    stateVersion = "23.11";
  };
  personal-vm = mkNixosConf {
    system = "x86_64-linux";
    hostname = "personal-vm";
    stateVersion = "25.05";
  };
}
