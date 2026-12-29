{
  ...
}:
{
  flake.modules.homeManager.kitty = {
    programs.kitty = {
      enable = true;
      font = {
        name = "JetBrainsMono Nerd Font";
        size = 11;
      };
      extraConfig = ''
        include themes/noctalia.conf
      '';
      settings = {
        background_opacity = "0.85";
        background_blur = 1; # 1 to 64
      };
    };
  };
}
