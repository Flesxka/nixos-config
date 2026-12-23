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

    loader = {
      timeout = lib.mkForce 3;
      efi.canTouchEfiVariables = true;

      systemd-boot.enable = false;

      limine = {
        enable = true;
        maxGenerations = 10;
        enableEditor = false;

        extraConfig = ''
          default_entry: Windows 11
          timeout: 3
        '';

        style = {
          wallpapers = [ ./wallpaper.png ];
          wallpaperStyle = "stretched";

          graphicalTerminal = {
            margin = 64;
            marginGradient = 0;
            background = "ff2d2d2d";
            foreground = "e5e9f0";
            palette = "2d2d2d;bf616a;a3be8c;ebcb8b;5277c3;b48ead;7ebae4;e5e9f0";
            brightPalette = "4c566a;bf616a;a3be8c;ebcb8b;5277c3;b48ead;7ebae4;eceff4";
          };
        };

        extraEntries = ''
          /Windows 11
            protocol: efi
            path: uuid(0f36e06c-e88f-4c07-9564-c1ee14d8c320):/EFI/Microsoft/Boot/bootmgfw.efi
        '';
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
