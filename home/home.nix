{
  config,
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    inputs.lazyvim.homeManagerModules.default
    ./shell.nix
    ./neovim.nix
    ./fastfetch.nix
  ];

  home.username = "znaki";
  home.homeDirectory = "/home/znaki";
  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    # Мессенджеры
    telegram-desktop
    discord
    vencord

    # Утилиты для терминала
    git
    curl
    btop
    ripgrep
    fd
    fzf
    bat
    eza
    zoxide
    pywal16
    matugen
  ];

  programs.home-manager.enable = true;
  programs.lazyvim = {
    enable = true;
    extras = {
      lang.nix.enable = true;
    };
  };
}
