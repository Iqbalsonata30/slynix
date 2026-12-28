{
  imports = [
    ./appearance.nix
    ./git.nix
    ./housekeeping.nix
    ./packages.nix
    ./starship.nix
    ./tmux.nix
    ../nixvim
  ];

  home.username = "iqbalsonata";
  home.homeDirectory = "/home/iqbalsonata";
  # Keep the compatibility defaults from the first Home Manager setup.
  home.stateVersion = "25.11";

  programs.home-manager.enable = true;
}
