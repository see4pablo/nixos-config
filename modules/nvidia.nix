{ config, ... }:

# ThinkPad T480 with GeForce MX150 (Pascal) + Intel UHD 620.
# Intel drives the screen; the NVIDIA GPU sleeps until an app is launched
# with `nvidia-offload <app>` (PRIME render offload).
{
  services.xserver.videoDrivers = [ "modesetting" "nvidia" ];

  hardware.nvidia = {
    # Pascal support ends at the 580 branch; `stable` (620+) no longer runs it.
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    open = false; # open kernel modules require Turing (GTX 16xx) or newer
    modesetting.enable = true;
    powerManagement.enable = true;

    prime = {
      offload.enable = true;
      offload.enableOffloadCmd = true; # provides `nvidia-offload`
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };
}
