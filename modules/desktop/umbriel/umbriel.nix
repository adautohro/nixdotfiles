{
  inputs,
  ...
}:
{
  flake.modules.nixos.umbriel = {
    imports = [
      inputs.umbriel.nixosModules.default
    ];

    programs.umbriel = {
      enable = true;
    };

  };

  flake.modules.homeManager.umbriel = {
    imports = [
      inputs.umbriel.homeModules.default
    ];

    programs.umbriel = {
      enable = true;
    };

    xdg.configFile."umbriel/config.toml".source = ./config.toml;
  };
}
