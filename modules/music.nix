{ pkgs, inputs, ... }:

# Music production: Bitwig, SuperCollider + TidalCycles
let
  # Wrap every binary of a package so it uses PipeWire's libjack (same as
  # launching it with `pw-jack`), without touching the rest of the system.
  withPwJack = pkg: pkgs.symlinkJoin {
    name = "${pkg.name}-pw-jack";
    paths = [ pkg ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      for f in $out/bin/*; do
        wrapProgram "$f" --prefix LD_LIBRARY_PATH : ${pkgs.pipewire.jack}/lib
      done
    '';
  };
in
{
  imports = [ inputs.musnix.nixosModules.musnix ];

  # Real-time audio: rt priority/memlock limits for the `audio` group,
  # performance CPU governor, threadirqs, lower swappiness, etc.
  musnix.enable = true;
  users.users.pablo.extraGroups = [ "audio" ];

  # Default ~10.7 ms at 512/48000: safe on the T480's onboard codec. JACK
  # apps (Bitwig's buffer setting) can request less, down to min-quantum.
  services.pipewire.extraConfig.pipewire."92-low-latency" = {
    "context.properties" = {
      "default.clock.rate" = 48000;
      "default.clock.allowed-rates" = [ 44100 48000 96000 ];
      "default.clock.quantum" = 512;
      "default.clock.min-quantum" = 128;
      "default.clock.max-quantum" = 1024;
    };
  };

  # Keep the onboard codec (ALC257) awake: its 10 s power-save causes pops
  # and resyncs when audio starts/stops.
  boot.extraModprobeConfig = ''
    options snd_hda_intel power_save=0 power_save_controller=N
  '';

  # Make plugins installed via Nix visible under /run/current-system/sw/lib.
  environment.pathsToLink = [ "/lib/vst" "/lib/vst3" "/lib/clap" "/lib/lv2" "/lib/ladspa" ];
  environment.sessionVariables = let
    sw = "/run/current-system/sw/lib";
  in {
    VST_PATH = "$HOME/.vst:${sw}/vst";
    VST3_PATH = "$HOME/.vst3:${sw}/vst3";
    CLAP_PATH = "$HOME/.clap:${sw}/clap";
    LV2_PATH = "$HOME/.lv2:${sw}/lv2";
    LADSPA_PATH = "$HOME/.ladspa:${sw}/ladspa";
  };

  environment.systemPackages = with pkgs; [
    # JACK apps, wrapped to use PipeWire as the JACK server
    (withPwJack bitwig-studio)
    (withPwJack supercollider-with-plugins)
    pipewire.jack # `pw-jack <app>` for any other JACK app

    # MIDI and routing tools
    alsa-utils # aconnect -l, aseqdump, amidi -l
    qpwgraph   # patchbay for PipeWire audio/MIDI connections

    # Live coding
    (haskellPackages.ghcWithPackages (p: [ p.tidal ]))

    # Plugins (VST3/CLAP): add more here, e.g. surge-xt, vital, lsp-plugins
  ];
}
