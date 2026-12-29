{
  ...
}:
{
  flake.modules.nixos.niri = {
    programs.niri.enable = true;
  };

  flake.modules.homeManager.niri = {
    wayland.windowManager.niri = {
      enable = true;
    };
    xdg.configFile."niri/config.kdl".source = ./config.kdl;
  };
}
