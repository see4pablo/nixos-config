{
  description = "pablo's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # Neovim plugin for TidalCycles (not in nixpkgs).
    # Pinned by flake.lock; update with `nix flake update vim-tidal`.
    vim-tidal = {
      url = "github:tidalcycles/vim-tidal";
      flake = false;
    };

    # Real-time audio tuning for music production.
    musnix = {
      url = "github:musnix/musnix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, ... }@inputs: {
    nixosConfigurations.pablo-nixos = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [ ./configuration.nix ];
    };
  };
}
