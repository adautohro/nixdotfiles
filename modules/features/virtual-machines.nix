{
  ...
}:
{
  flake.modules.nixos.virtual-machines = { pkgs, ... }: {
    # Virtual machines
    programs.virt-manager.enable = true;
    virtualisation = {
      libvirtd = {
        enable = true;
        qemu = {
          swtpm.enable = true;
          vhostUserPackages = with pkgs; [ virtiofsd ];
        };
      };
      spiceUSBRedirection.enable = true;
    };
  };
}
