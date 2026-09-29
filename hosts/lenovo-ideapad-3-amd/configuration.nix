# Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{
  config,
  pkgs,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
    ./core
    ./core/amd.nix
    ./core/laptop.nix
    ./features/gaming.nix
    ./features/ram-compression.nix
  ];

  networking.hostName = "orion";
  environment.shellAliases = {
    nix-switch = "sudo nixos-rebuild-switch --flake /home/adautohro/.config/nixos/flake.nix#orion";
  };

  services.geoclue2.enable = true; # Wireless GPS support
  services.gpsd.enable = true; # Dedicated GPS support

  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      cursor.size = 24;
      keyboard.layout = "pt-BR";
    };
    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Original-Ice";
    };
  };
  services.displayManager.noctalia-greeter.passwordlessSyncUsers = [ "adautohro" ];

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."adautohro" = {
    isNormalUser = true;
    description = "Adauto Henrique Roseo de Oliveira";
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
      "audio"
    ];
    packages = with pkgs; [ ];
    shell = pkgs.zsh; # User default shell
  };

  # Programs
  programs.niri = {
    enable = true;
  };

  programs.zsh.enable = true;

  # System packages
  environment.systemPackages = with pkgs; [
    git
    protonup-qt
  ];

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;
}
