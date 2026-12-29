{
  ...
}:
{
  flake.modules.nixos.gaming = { pkgs, ... }: {
    boot.kernel.sysctl = {
      "vm.max_map_count" = 2147483642; # Improve gaming compatibility (DONT CHANGE)
    };

    programs.steam = {
      enable = true;
      gamescopeSession.enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
      extraCompatPackages = with pkgs; [
        proton-ge-bin
      ];
      protontricks.enable = true;
    };

    hardware.steam-hardware.enable = true;

    # TODO: refactor this
    hardware.amdgpu.initrd.enable = true;
    hardware.uinput.enable = true;
    services.udev.packages = [
      pkgs.game-devices-udev-rules
    ];

    programs.gamemode.enable = true;
    programs.gamescope.enable = true;

    # GPU control
    services.lact = {
      enable = true;
    };
  };
}
