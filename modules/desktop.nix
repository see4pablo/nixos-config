{ ... }:

{
  # Graphics (OpenGL/Vulkan)
  hardware.graphics.enable = true;

  # KDE Plasma 6 (X11 kept enabled for the X11 session)
  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Audio via PipeWire
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Bluetooth (Plasma shows its applet automatically; headsets go through PipeWire)
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  # Printing
  services.printing.enable = true;

  # Browser
  programs.firefox.enable = true;
}
