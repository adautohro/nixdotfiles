{
  inputs,
  ...
}:
{
  flake.modules.nixos.orion = { pkgs, ... }: {
    imports = [
      ./_hardware.nix
    ]
    ++ (with inputs.self.modules.nixos; [
      user-adauto
      laptop
      base
      gaming
      ram-compression
      containers
      noctalia
      niri
      umbriel
      zsh
    ]);

    environment.systemPackages = with pkgs; [
      git
    ];
    services.openssh.enable = true;

    system.stateVersion = "26.05";
  };
}
