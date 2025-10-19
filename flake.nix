{
  description = "Chris's unified Nix flake for NixOS, Darwin, and Home Manager";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
    home-manager = {
      url = "github:nix-community/home-manager/release-25.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    darwin = {
      url = "github:LnL7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, darwin, ... } @ inputs:
  let
    mkPkgs = system:
      import nixpkgs {
        inherit system;
        # overlays = [ (import ./overlays) ];
        config = {
          allowUnfree = true;
          # permittedInsecurePackages = [ ];
        };
      };

    lib = import ./lib/lib.nix;

  in {
    nixosConfigurations = import ./nixosConfigurations.nix mkPkgs inputs;
    darwinConfigurations = import ./darwinConfigurations.nix mkPkgs inputs;
    homeConfigurations = import ./homeConfigurations.nix mkPkgs inputs;
  }
}
