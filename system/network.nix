{
  config,
  pkgs,
  inputs,
  ...
}:

let
  tg-proxy = inputs.tg-ws-proxy.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
{
  # Happ VPN (из ./happ-nixos/happ-module.nix)
  services.happ.enable = true;

  # Кэширование DNS и ограничение одновременных соединений
  services.resolved.enable = true;
  nix.settings.http-connections = 4;

  networking.networkmanager.enable = true;

  # Добавляем пакет в систему (чтобы команда была доступна в терминале)
  environment.systemPackages = [ tg-proxy ];

  # Фоновый сервис tg-ws-proxy
  systemd.services.tg-ws-proxy = {
    description = "Telegram WebSocket Proxy";
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    wantedBy = [ "multi-user.target" ];

    serviceConfig = {
      # Запускаем основной бинарник из пакета (по умолчанию слушает 127.0.0.1:1443)
      ExecStart = "${pkgs.lib.getExe tg-proxy}";
      Restart = "on-failure";
      RestartSec = 5;
      DynamicUser = true;
    };
  };
}
