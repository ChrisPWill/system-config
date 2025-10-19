mkPkgs inputs @ {
  nixpkgs,
  nix-darwin,
  home-manager,
  ...
}: let
  theme = import ./utils/theme.nix;
  mkDarwinConfig = {
    system,
    hostname,
    stateVersion,
    extraHomeModules ? [],
  }:
    let
      pkgs = mkPkgs system;
    in nix-darwin.lib.darwinSystem {
      inherit system;
      specialArgs = { inherit inputs pkgs theme; };
      modules = [
        ./hosts/${hostname}

        home-manager.darwinModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.cwilliams = import ./users/cwilliams/home.nix stateVersion extraHomeModules;
            extraSpecialArgs = {inherit inputs pkgs theme system;};
          };
        }
      ];
    };
in {
  cwilliams-work-laptop-aarch64darwin = mkDarwinConfig {
    hostname = "cwilliams-work-laptop-aarch64darwin";
    system = "aarch64-darwin";
    stateVersion = "23.11";
    # extraHomeModules = [
    #   {
    #     programs.nixvim.custom.enableCopilot = true;
    #   }
    # ];
  };
}
