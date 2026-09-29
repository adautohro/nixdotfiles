{
  inputs,
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    inputs.zen-browser.homeModules.beta
    inputs.nix-flatpak.homeManagerModules.nix-flatpak
    ./../home/niri.nix
    ./../home/nvf.nix
    ./../home/noctalia.nix
    ./../home/obsidian.nix
    ./../home/zen-browser.nix
    ./../home/zsh.nix
    ./../home/zed.nix
    ./../home/kitty.nix
    ./../home/yazi.nix
  ];

  home.username = "adautohro";
  home.homeDirectory = "/home/adautohro";

  home.preferXdgDirectories = true;

  # targets.genericLinux.enable = true; # Non NixOS

  fonts.fontconfig.enable = true; # Manage system fonts

  #Packages that should be installed in the user profile
  home.packages = with pkgs; [
    bitwarden-desktop
    heroic
    fastfetch
    fd
    ripgrep
    cine
    qimgv
    mission-center
    snapshot
    opencpn
    localsend
    kdePackages.okular
    bibata-cursors
    xdg-desktop-portal-termfilechooser
    ouch # Fast compression and de compression
    thunderbird
    zapzap
    jellyfin # Server
    jellyfin-desktop
    feishin
    nerd-fonts.jetbrains-mono
  ];

  # Add the support to the default user directories on XDG system
  xdg = {
    enable = true;
    portal = {
      enable = true;
      extraPortals = lib.mkForce [ pkgs.xdg-desktop-portal-termfilechooser ];

      config.common = lib.mkForce {
        "org.freedesktop.impl.portal.FileChooser" = "termfilechooser";
      };
    };

    userDirs = {
      enable = true;
      createDirectories = true;
    };
  };

  xdg.configFile."xdg-desktop-portal-termfilechooser/config".text = ''
    [cmd]
    cmd=kitty --class yazi-chooser -e yazi %f --choser-file=%o
  '';

  gtk = {
    enable = true;
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
  };

  qt = {
    enable = true;
    platformTheme.name = "gtk3";
  };

  # Manage the wallpapers
  home.file = {
    "${config.xdg.userDirs.pictures}/wallpapers" = {
      source = ./wallpapers;
      recursive = true;
    };
  };

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    name = "Bibata-Original-Ice";
    package = pkgs.bibata-cursors;
    size = 24;
  };

  programs.mangohud.enable = true;

  programs.git = {
    enable = true;
    settings = {
      user.name = "Adauto H. R. de Oliveira";
      user.email = "112290445+adautohro@users.noreply.github.com";

      alias = {
        s = "status --short";
        l = "log --graph --pretty --abbrev-commit";
        cm = "commit --message";
        aa = "add --all";
      };

      init.defaultBranch = "main";
    };
  };

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.calibre = {
    enable = true;
  };

  programs.sioyek = {
    enable = true;
  };

  programs.zoxide.enable = true;

  programs.devenv = {
    enable = true;
    enableZshIntegration = true;
  };

  services.flatpak.packages = [
    "com.actualbudget.actual"
    "io.github.astralvixen.geforce-infinity"
  ];

  #Let home-manager install and manage itself
  programs.home-manager.enable = true;

  # Dont change this
  home.stateVersion = "26.05";
}
