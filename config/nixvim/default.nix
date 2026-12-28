{inputs, ...}: {
  programs.nixvim = {
    imports = [
      ./config/keymappings.nix
      ./config/settings.nix
      ./plugins/colorscheme.nix
      ./plugins/completion.nix
      ./plugins/dressing.nix
      ./plugins/formatting.nix
      ./plugins/gitsign.nix
      ./plugins/harpoon.nix
      ./plugins/illuminate.nix
      ./plugins/lsp.nix
      ./plugins/neotree.nix
      ./plugins/nvim-autopairs.nix
      ./plugins/smart-splits.nix
      ./plugins/treesitter.nix
      ./plugins/telescope.nix
      ./plugins/nvim-spectre.nix
    ];

    enable = true;
    nixpkgs.source = inputs.nixpkgs;

    plugins.lualine.enable = true;
    plugins.vim-surround.enable = true;
    plugins.web-devicons.enable = true;
    plugins.trouble.enable = true;
  };
}
