{ pkgs, ... }:

# Wayland desktop: niri (compositor) + Dux Shell (bar, launcher, notifications,
# lock screen...) + Dux Greeter (login screen). All three come from nixpkgs, so
# they follow the system's nixpkgs and are served by cache.nixos.org.
#
# User-level config stays mutable in $HOME on purpose: Dux Shell writes to
# ~/.config/dms and to the niri includes in ~/.config/niri/dms/ from its own
# settings UI, which would break if Nix made those files read-only.
{
  # Compositor. Also registers the "niri" session, portals and gnome-keyring.
  programs.niri.enable = true;

  # Shell. Its systemd user service (`dms`) starts with graphical-session.target,
  # which niri-session brings up, so niri needs no spawn-at-startup for it.
  programs.dux-shell.enable = true;

  # Login screen: runs on greetd inside a niri instance.
  services.displayManager.dux-greeter = {
    enable = true;
    compositor.name = "niri";
    # Copy wallpaper/theme from my shell config so the greeter matches it.
    configHome = "/home/pablo";
  };

  environment.systemPackages = with pkgs; [
    # niri has no built-in XWayland; it starts this automatically when it is in
    # PATH. Needed for X11-only apps (Steam, many games, some Electron apps).
    xwayland-satellite

    # File manager. Same app the niri portal already uses as the "Open/Save"
    # dialog (programs.niri.useNautilus), so both look and behave the same.
    nautilus
  ];
}
