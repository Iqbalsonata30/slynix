{pkgs, ...}: {
  home.pointerCursor = {
    enable = true;

    package = pkgs.adwaita-icon-theme;
    name = "Adwaita";
    size = 24;
  };

  home.packages = with pkgs; [
    papirus-icon-theme
    fira-code
    nerd-fonts.fira-code
    fira-code-symbols
    liberation_ttf
    noto-fonts
    noto-fonts-color-emoji
  ];
}
