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

  systemd.services.nix-daemon.environment = {
    http_proxy = "http://127.0.0.1:10809";
    https_proxy = "http://127.0.0.1:10809";
    all_proxy = "socks5h://127.0.0.1:10808";
  };

  services.resolved.enable = true;
  nix.settings.http-connections = 4;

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
