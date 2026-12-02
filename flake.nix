{
  description = "Cat's Nixos Config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager/release-26.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    nur.url = "github:nix-community/nur";

    terminal-config.url = "git+https://codeberg.org/BoxC4T/terminal-config";

    vicinae.url = "github:vicinaehq/vicinae";

    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
  };

  outputs = {
    self,
    nixpkgs,
    nixpkgs-unstable,
    home-manager,
    nixos-hardware,
    terminal-config,
    nur,
    ...
  } @ inputs: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    pkgs-unstable = nixpkgs-unstable.legacyPackages.${system};
  in {
    nixosConfigurations.NixWork = nixpkgs.lib.nixosSystem {
      inherit system;
      modules = [
        ./system/configuration.nix
        nixos-hardware.nixosModules.framework-16-7040-amd
        {nixpkgs.overlays = [inputs.nur.overlays.default];}
      ];
      specialArgs = {
        inherit pkgs-unstable;
      };
    };
    homeConfigurations.cat = home-manager.lib.homeManagerConfiguration {
      inherit pkgs;
      modules = [
        ./home
        {
          imports = [terminal-config.homeManagerModules.default];
          terminal.nhFlake = "/home/cat/nixos-config/";
        }
        {nixpkgs.overlays = [inputs.nur.overlays.default];}
      ];
      extraSpecialArgs = {
        inherit pkgs-unstable inputs;
      };
    };
  };
}
