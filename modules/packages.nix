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
    protonup-qt
    steam-run

    # Development
    claude-code

    # Apps
    discord
  ];
}
