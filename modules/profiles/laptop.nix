{ ... }:
{
  flake.modules.nixos.laptop = {
    # Battery
    services.tlp = {
      enable = true; # Power manager for laptops
      pd.enable = true; # power-profiles-daemon compatibility
    };

    services.upower.enable = true; # Dbus interface for power managers
    services.libinput.enable = true; # Enable touchpad support
  };
}
