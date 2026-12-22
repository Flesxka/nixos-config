{ config, pkgs, ... }:

{
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
  };

  # Автоочистка старых поколений раз в неделю
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  # Запуск обычных Linux-бинарников (удобно для модов, игр, утилит)
  programs.nix-ld.enable = true;

  # Умный вывод ошибок Nix, анализаторы и утилиты
  environment.systemPackages = with pkgs; [
    nh           # удобная обёртка над nixos-rebuild (с красивым выводом)
    nix-output-monitor # nom: понятные логи сборки
    nvd          # сравнение версий пакетов между поколениями
    nix-tree     # просмотр, что сколько весит в /nix/store
    nixfmt # автоформаттер .nix файлов
  ];

  # Глобальные алиасы (работают и в bash, и в fish)
  environment.shellAliases = {
    nrs = "sudo nixos-rebuild switch --flake ~/nixos-config#nixos";
    nrt = "sudo nixos-rebuild test --flake ~/nixos-config#nixos";
    nru = "nix flake update --flake ~/nixos-config";
    nrb = "nh os switch ~/nixos-config";
    ngc = "sudo nix-collect-garbage -d";
  };
}
