{
  description = "NixOS Config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    nix-flatpak.url = "github:gmodena/nix-flatpak?ref=latest";
    nixcord.url = "github:kaylorben/nixcord";
    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    umbriel = {
      url = "github:noctalia-dev/umbriel";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
  };

  outputs = { self, nixpkgs, home-manager, nix-flatpak, nixvim, stylix, ... }@inputs:
    let
      system = "x86_64-linux";
      username = "jakub";
      mkHost = host: nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = {
          inherit inputs host username;
          profile = host;
        };
        modules = [
          ./hosts/${host}
          nix-flatpak.nixosModules.nix-flatpak
          stylix.nixosModules.stylix
        ];
      };
    in
    {
      nixosConfigurations = {
        desktop = mkHost "desktop";
        x270 = mkHost "x270";
      };
    };
}
