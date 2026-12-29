{
  inputs,
  config,
  ...
}:
let
  mkNixHost =
    hostName: system:
    inputs.nixpkgs.lib.nixosSystem {
      inherit system;
      modules = [
        config.flake.modules.nixos.${hostName}
        config.flake.modules.nixos.nixpkgs
        inputs.home-manager.nixosModules.home-manager
        {
          networking.hostName = hostName;
          environment.shellAliases = {
            nix-switch = "sudo nixos-rebuild switch --flake /home/adautohro/.config/nixos#${hostName}";
            update = "sudo nix flake update --flake /home/adautohro/.config/nixos";
          };
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
        }
      ];
    };
in
{
  flake.nixosConfigurations = {
    orion = mkNixHost "orion" "x86_64-linux";
  };
  #   flake = {
  #     nixosConfigurations = {
  #       orion = nixpkgs.lib.nixosSystem {
  #         specialArgs = { inherit inputs; }; # Pass the inputs dependencies to all modules below
  #         modules = [
  #           ({ config, pkgs, ... }: {
  #             nixpkgs.overlays = [
  #               (final: prev: {
  #                 unstable = import nixpkgs-unstable {
  #                   inherit (final) config;
  #                   inherit (final.stdenv.hostPlatform) system;
  #                 };
  #               })
  #             ];
  #           })
  #
  #           ./hosts/lenovo-ideapad-3-amd
  #           nixos-hardware.nixosModules.lenovo-ideapad-15alc6
  #           home-manager.nixosModules.home-manager
  #           {
  #             home-manager.useGlobalPkgs = true;
  #             home-manager.useUserPackages = true;
  #             home-manager.extraSpecialArgs = { inherit inputs; };
  #             home-manager.backupFileExtension = "backup";
  #             home-manager.users.adautohro = ./hosts/lenovo-ideapad-3-amd/home.nix;
  #           }
  #         ];
  #       };
  #     };
  #   };
}
