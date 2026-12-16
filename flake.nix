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
  };

  outputs = { nixpkgs, ... }@inputs: {
    nixosConfigurations.pablo-nixos = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [ ./configuration.nix ];
    };
  };
}
