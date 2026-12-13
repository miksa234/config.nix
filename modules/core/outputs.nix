{
  config,
  inputs,
  lib,
  ...
}:
let
  configurations = config.dendritic.configurations;
in
{
  config.flake = {
    nixosConfigurations = lib.mapAttrs (
      _: target:
      inputs.nixpkgs.lib.nixosSystem {
        system = target.system;
        specialArgs = { inherit inputs; };
        modules = [ target.module ];
      }
    ) configurations.nixos;

    darwinConfigurations = lib.mapAttrs (
      _: target:
      inputs.nix-darwin.lib.darwinSystem {
        system = target.system;
        specialArgs = { inherit inputs; };
        modules = [ target.module ];
      }
    ) configurations.darwin;

    homeConfigurations = lib.mapAttrs (
      _: target:
      inputs.home-manager.lib.homeManagerConfiguration {
        pkgs = import inputs.nixpkgs {
          system = target.system;
          config.allowUnfree = true;
        };
        extraSpecialArgs = {
          inherit inputs;
          hostPlatform = inputs.nixpkgs.lib.systems.elaborate target.system;
        };
        modules = [ target.module ];
      }
    ) configurations.home;
  };

  config.perSystem =
    { system, ... }:
    let
      forThisSystem = lib.filterAttrs (_: target: target.system == system);
      inherit (config.flake) nixosConfigurations darwinConfigurations homeConfigurations;
    in
    {
      checks =
        lib.mapAttrs' (
          name: _: lib.nameValuePair "nixos-${name}" nixosConfigurations.${name}.config.system.build.toplevel
        ) (forThisSystem configurations.nixos)
        // lib.mapAttrs' (name: _: lib.nameValuePair "darwin-${name}" darwinConfigurations.${name}.system) (
          forThisSystem configurations.darwin
        )
        // lib.mapAttrs' (
          name: _: lib.nameValuePair "home-${name}" homeConfigurations.${name}.activationPackage
        ) (forThisSystem configurations.home);
    };
}
