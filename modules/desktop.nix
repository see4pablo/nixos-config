{ ... }:

{
  # Graphics (OpenGL/Vulkan)
  hardware.graphics.enable = true;

  # The desktop session itself (niri + Dux Shell + greeter) is in ./dux-shell.nix

  # Audio via PipeWire
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Bluetooth (Dux Shell shows its own applet; headsets go through PipeWire)
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  # Printing
  services.printing.enable = true;

  # Browser
  programs.firefox.enable = true;
}
