mkPkgs inputs @ {
  nixpkgs,
  home-manager,
  ...
}: let
  theme = import ./utils/theme.nix;
  mkHomeConfig = {
    system,
    stateVersion,
    ...
  }:
    let
      pkgs = mkPkgs system;
    in home-manager.lib.homeManagerConfiguration {
      extraSpecialArgs = {inherit inputs theme pkgs;};
      modules = [
        ./users/chris/home.nix
      ];
    };
in {
  "cwilliams@personal-pc-win" = mkHomeConfig {
    stateVersion = "25.05";
    system = "x86_64-linux";
    extraModules = [];
  };
}
