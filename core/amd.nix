{
  pkgs,
  ...
}:
{
  services.xserver.videoDrivers = [ "amdgpu" ];

  hardware.amdgpu.overdrive.enable = true; # Enable overclock support
  hardware.amdgpu.opencl.enable = true; # Enable OpenCL support
  hardware.amdgpu.zluda.enable = true; # Enable CUDA support
}
