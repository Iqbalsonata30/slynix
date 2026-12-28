{pkgs, ...}: {
  home.packages = with pkgs; [
    htop
    yamlfmt
    yamllint
    clang-tools
    minikube
    rustup
    tmux-sessionizer
    codex
    zig
    qemu
    mc
    go
    opencode
    rtk
    ripgrep
    uv
    vimPlugins.nvim-web-devicons
    bun
    typescript
    typescript-language-server
    nodejs
    yaml-language-server
  ];
}
