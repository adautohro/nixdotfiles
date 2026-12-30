{
  ...
}:
{
  flake.modules.nixos.base = { pkgs, ... }: {
    # Bootloader.
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    time.timeZone = "America/Fortaleza";

    # Select internationalisation properties.
    i18n.defaultLocale = "pt_BR.UTF-8";

    i18n.extraLocaleSettings = {
      LC_ADDRESS = "pt_BR.UTF-8";
      LC_IDENTIFICATION = "pt_BR.UTF-8";
      LC_MEASUREMENT = "pt_BR.UTF-8";
      LC_MONETARY = "pt_BR.UTF-8";
      LC_NAME = "pt_BR.UTF-8";
      LC_NUMERIC = "pt_BR.UTF-8";
      LC_PAPER = "pt_BR.UTF-8";
      LC_TELEPHONE = "pt_BR.UTF-8";
      LC_TIME = "pt_BR.UTF-8";
    };

    environment.systemPackages = with pkgs; [
      vim
      wget
      curl
      playerctl # Media player buttons support
      unrar
      unzip
      usbutils
      usbview
    ];

    # Networking and internet
    networking.networkmanager.enable = true;
    networking.firewall.enable = true;

    # Enable the X11 windowing system.
    services.xserver.enable = true;
    services.xserver.desktopManager.runXdgAutostartIfNone = true;
    # Configure keymap in X11
    services.xserver.xkb = {
      layout = "br";
      variant = "abnt2";
    };
    # Configure console keymap
    console.keyMap = "br-abnt2";

    environment.sessionVariables = {
      QT_QPA_PLATFORMTHEME = "xdgdesktopportal"; # Make Qt support File Choosers
    };

    xdg = {
      portal = {
        xdgOpenUsePortal = true;
        enable = true;
        wlr.enable = true;
        extraPortals = [
          pkgs.xdg-desktop-portal-gtk
        ];
      };
    };

    # Enable the key bank for system apps
    services.gnome.gnome-keyring.enable = true;
    security.pam.services.login.enableGnomeKeyring = true;
    services.accounts-daemon.enable = true;

    services.dbus.enable = true;
    services.gvfs.enable = true; # Mount, trash and other funcionalities
    services.tumbler.enable = true; # Thumbnail support for images
    services.udisks2.enable = true; # External drive mounting support

    # Enable CUPS to print documents.
    services.printing.enable = true;

    # Enable support for flatpak
    services.flatpak.enable = true;

    security.polkit.enable = true;

    programs.appimage = {
      enable = true;
      binfmt = true;
    };

    # Hardware
    hardware.enableAllFirmware = true; # Allow unfree firmware
    hardware.enableRedistributableFirmware = true; # Firmware updates support
    hardware.bluetooth.enable = true;
    hardware.bluetooth.powerOnBoot = true; # Enable Bluetooth on boot

    hardware.graphics.enable = true; # Enable GPU acceleration
    hardware.graphics.enable32Bit = true;

    # Sound
    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      wireplumber.enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    programs.tack = {
      enable = true;
      package = pkgs.unstable.tack;
    };

    # Better FHS support
    programs.nix-ld = {
      enable = true;
      libraries = with pkgs; [
        gtk3
        gsettings-desktop-schemas
      ];
    };

    # Nix system
    nix.settings.auto-optimise-store = true; # Remove unnecessary store file copies
    nixpkgs.config.allowUnfree = true; # Allow unfree packages
    # Auto clean old system snapshots
    nix.gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d +3";
    };
  };
}
