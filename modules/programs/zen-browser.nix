{
  inputs,
  ...
}:
{
  flake.modules.homeManager.zen-browser = {
    imports = [
      inputs.zen-browser.homeModules.beta
    ];

    programs.zen-browser = {
      enable = true;
      setAsDefaultBrowser = true;

      profiles.default = {
        id = 0;
        name = "default";
        isDefault = true;

        settings = {
          "zen.ui.migration.compact-mode-button-added" = true;
          "zen.view.compact-mode" = true;
          "zen.view.compact.enable-at-startup" = true;
          "zen.view.compact.hide-tabbar" = true;
          "zen.view.compact.hide-toolbar" = true;
          "zen.view.single-toolbar" = false;
          "zen.view.use-single-toolbar" = false;
          "zen.welcome-screen.seen" = true;
          "zen.workspaces.continue-where-left-off" = true;
          "browser.ctrlTab.recentlyUsedOrder" = true;
          "browser.ctrlTab.SortByRecentlyUsed" = true;
          "intl.locale.requested" = "pt-BR,en-US";
        };

        mods = [
          "c01d3e22-1cee-45c1-a25e-53c0f180eea8" # Ghost Tabs
          "a6335949-4465-4b71-926c-4a52d34bc9c0" # Better Find Bar
        ];
      };

      policies = {
        DontCheckDefaultBrowser = true;
        ExtensionSettings = {
          "uBlock0@raymondhill.net" = {
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
            private-browsing = true;
          };
          "addon@darkreader.org" = {
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/darkreader/latest.xpi";
          };
          "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/bitwarden-password-manager/latest.xpi";
          };
        };
      };
    };
  };
}
