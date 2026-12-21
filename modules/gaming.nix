{ ... }:

{
  # Steam (also enables 32-bit graphics libraries). Windows games run via
  # Proton: Steam > Settings > Compatibility > enable Steam Play.
  # To use the NVIDIA GPU, set a game's launch options to:
  #   nvidia-offload %command%
  programs.steam.enable = true;
}
