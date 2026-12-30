{
  inputs,
  ...
}:
{
  flake.modules.nixos.noctalia = { pkgs, ... }: {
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
    services.udev.extraRules = ''
      SUBSYSTEM=="usb", ATTR{idVendor}=="4c4a", ATTR{idProduct}=="c755", MODE="0666"
    '';

    nix.settings = {
      extra-substituters = [ "https://noctalia.cachix.org" ];
      extra-trusted-public-keys = [
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      ];
    };
  };

  flake.modules.homeManager.noctalia = {
    imports = [
      inputs.noctalia.homeModules.default
    ];

    programs.noctalia.enable = true;
    xdg.configFile."noctalia/config.toml".source = ./config.toml;
  };
}
