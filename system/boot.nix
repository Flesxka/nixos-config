{
  config,
  pkgs,
  lib,
  ...
}:

{
  boot = {
    # Свежее ядро (важно для Intel Arrow Lake-P и RTX 5060)
    kernelPackages = pkgs.linuxPackages_latest;

    # Отключение watchdog + бесшумная загрузка (Quiet Boot)
    kernelParams = [
      "nowatchdog"
      "modprobe.blacklist=iTCO_wdt,sp5100_tco"
      "quiet"
      "splash"
      "boot.shell_on_fail"
      "loglevel=3"
      "rd.systemd.show_status=false"
      "rd.udev.log_level=3"
      "udev.log_priority=3"
    ];
    blacklistedKernelModules = [
      "iTCO_wdt"
      "sp5100_tco"
    ];

    # Кастомная тема Plymouth из adi1090x-plymouth-themes
    plymouth = {
      enable = true;
      theme = "lone";
      themePackages = [
        (pkgs.adi1090x-plymouth-themes.override {
          selected_themes = [ "lone" ];
        })
      ];
    };

    # Скрываем ранний вывод консоли (логи всегда доступны по нажатию Esc)
    consoleLogLevel = 0;

    # Удобный и аккуратный systemd-boot
    loader = {
      timeout = lib.mkForce 2; # 0 для мгновенного старта (меню откроется по удержанию Пробела)
      efi.canTouchEfiVariables = true;

      systemd-boot = {
        enable = true;
        consoleMode = "max";
        editor = false;
        configurationLimit = 10;
      };
    };
  };

  # Бесшовный переход на SDDM (включение самого SDDM остаётся в core.nix)
  services.displayManager.sddm.wayland.enable = true;

  # Отключаем мигание текстового tty1 перед стартом SDDM
  systemd.services."getty@tty1".enable = false;
  systemd.services."autovt@tty1".enable = false;

  # Быстрое выключение/перезагрузка
  systemd.settings.Manager = {
    DefaultTimeoutStopSec = "10s";
  };
}
