{
  ...
}:
{
  flake.modules.homeManager.yazi = { pkgs, ... }: {
    programs.yazi = {
      enable = true;
      enableZshIntegration = true;
      plugins = {
        mount = pkgs.yaziPlugins.mount;
      };

      keymap = {
        manager.prepend_keymap = [
          {
            on = [ "M" ];
            run = "yazi plugin mount";
            desc = "Open mount menu";
          }
        ];
      };
    };
  };
}
