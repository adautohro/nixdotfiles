{
  ...
}:
{
  flake.modules.nixos.ram-compression = {
    # Better RAM eficiency
    zramSwap = {
      enable = true;
      priority = 100;
      algorithm = "ztsd";
      memoryPercent = 50;
    };
  };
}
