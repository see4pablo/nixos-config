{ pkgs, ... }:

# Live coding: SuperCollider + TidalCycles
{
  environment.systemPackages = with pkgs; [
    supercollider-with-plugins
    (haskellPackages.ghcWithPackages (p: [ p.tidal ]))
    pipewire.jack
  ];
}
