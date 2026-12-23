{
  config,
  pkgs,
  inputs,
  ...
}:

{
  # Steam с поддержкой Remote Play и локального шаринга
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
    gamescopeSession.enable = true;
  };

  services.flatpak.packages = [
    "org.vinegarhq.Sober"
  ];

  # Оптимизация производительности в играх
  programs.gamemode.enable = true;
  programs.gamescope.enable = true;

  # Игровые лаунчеры
  environment.systemPackages = with pkgs; [
    lutris
    prismlauncher
    mangohud
    steam-run
    wineWow64Packages.full
    bottles
  ];
}
