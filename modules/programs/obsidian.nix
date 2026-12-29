{
  ...
}:
{
  flake.modules.homeManager.obsidian = {
    programs.obsidian = {
      enable = true;
      cli.enable = true;
      defaultSettings = {
        hotkeys = {
          "templates:insert-template" = {
            modifiers = [ "Mod" ];
            key = "T";
          };

          "new-tab" = { };
        };
      };
    };
  };
}
