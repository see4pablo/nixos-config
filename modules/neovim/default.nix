{ pkgs, inputs, ... }:

let
  vim-tidal = pkgs.vimUtils.buildVimPlugin {
    pname = "vim-tidal";
    version = inputs.vim-tidal.shortRev or "unstable";
    src = inputs.vim-tidal;
  };
in
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    configure = {
      customLuaRC = builtins.readFile ./init.lua;

      packages.myVimPackage = with pkgs.vimPlugins; {
        start = [
          catppuccin-nvim
          lualine-nvim
          nvim-tree-lua
          nvim-web-devicons
          telescope-nvim
          plenary-nvim
          gitsigns-nvim
          nvim-lspconfig
          nvim-cmp
          cmp-nvim-lsp
          vim-tidal
          (nvim-treesitter.withPlugins (p: [
            p.python
            p.nix
            p.lua
            p.bash
            p.json
            p.markdown
          ]))
        ];
      };
    };
  };

  # LSP servers used in init.lua
  environment.systemPackages = with pkgs; [
    pyright # Python completion and type checking
    ruff    # Python linter and formatter
  ];
}
