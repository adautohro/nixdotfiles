{
  ...
}:
{
  flake.modules.nixos.containers = { pkgs, ... }: {
    virtualisation = {
      containers.enable = true;
      podman = {
        enable = true;
      };
    };

    environment.systemPackages = with pkgs; [
      podman-compose
      podman-tui
    ];
  };

}
