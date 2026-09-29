{
  config,
  pkgs,
  ...
}:
{
  boot.kernel.sysctl = {
    "vm.max_map_count" = 2147483642; # Improve gaming compatibility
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

  programs.gamemode.enable = true;
  programs.gamescope.enable = true;

  # GPU control
  services.lact = {
    enable = true;
  };
}
