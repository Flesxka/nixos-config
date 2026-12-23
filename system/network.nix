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

  programs.throne = {
    enable = true;
    tunMode.enable = true;
    tunMode.setuid = true;
  };

  # Кэширование DNS и ограничение одновременных соединений
  services.resolved.enable = true;
  nix.settings.http-connections = 4;

  networking.networkmanager.enable = true;

  # Добавляем пакет в систему (чтобы команда была доступна в терминале)
  environment.systemPackages = [ tg-proxy ];

  systemd.services.tg-ws-proxy = {
    description = "Telegram WebSocket Proxy";
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    wantedBy = [ "multi-user.target" ];

    serviceConfig = {
      LoadCredential = "secret:/etc/tg-ws-proxy/secret";

      ExecStart = "${pkgs.writeShellScript "tg-ws-proxy-start" ''
        secret="$(cat "''${CREDENTIALS_DIRECTORY}/secret")"
        exec ${pkgs.lib.getExe tg-proxy} --secret "$secret"
      ''}";

      Restart = "on-failure";
      RestartSec = 5;
      DynamicUser = true;
    };
  };

}
