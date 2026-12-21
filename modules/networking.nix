{ ... }:

{
  networking.hostName = "pablo-nixos";
  networking.networkmanager.enable = true;

  # VPN mesh
  services.tailscale.enable = true;
}
