{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/system.nix
    ./modules/networking.nix
    ./modules/desktop.nix
    ./modules/dux-shell.nix
    ./modules/nvidia.nix
    ./modules/gaming.nix
    ./modules/users.nix
    ./modules/packages.nix
    ./modules/music.nix
    ./modules/neovim
  ];

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Release of the first install. Do NOT change it when upgrading NixOS.
  system.stateVersion = "26.05";
}
