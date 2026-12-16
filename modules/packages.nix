{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Terminal and utilities
    alacritty
    tmux
    wget
    ripgrep
    fd
    wl-clipboard
    steam-run

    # Development
    claude-code

    # Apps
    discord
  ];
}
