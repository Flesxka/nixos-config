{ config, pkgs, ... }:

{
  # Загрузчик systemd-boot
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.timeout = 5;

  # Свежее ядро (важно для Intel Arrow Lake-P и RTX 5060)
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Хостнейм и часовой пояс
  networking.hostName = "nixos";
  time.timeZone = "Asia/Barnaul";

  # Локаль
  i18n.defaultLocale = "ru_RU.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ru_RU.UTF-8";
    LC_IDENTIFICATION = "ru_RU.UTF-8";
    LC_MEASUREMENT = "ru_RU.UTF-8";
    LC_MONETARY = "ru_RU.UTF-8";
    LC_NAME = "ru_RU.UTF-8";
    LC_NUMERIC = "ru_RU.UTF-8";
    LC_PAPER = "ru_RU.UTF-8";
    LC_TELEPHONE = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
  };

  # Шрифты
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  # Рабочий стол KDE Plasma 6
  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Раскладка клавиатуры
  services.xserver.xkb = {
    layout = "us,ru";
    variant = "";
    options = "grp:alt_shift_toggle";
  };

  # Печать
  services.printing.enable = true;

  # Пользователь (Fish по умолчанию)
  programs.fish.enable = true;
  users.users.znaki = {
    isNormalUser = true;
    description = "ZnAkI";
    shell = pkgs.fish;
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
      "gamemode"
    ];
    packages = with pkgs; [
      kdePackages.kate
    ];
  };

  # Браузер Firefox и разрешение unfree-пакетов
  programs.firefox.enable = true;
  nixpkgs.config.allowUnfree = true;

  # Системные пакеты
  environment.systemPackages = with pkgs; [
    wget
    git
    curl
    pciutils
    unzip
    nftables
    wine
    efibootmgr
  ];

  # НЕ МЕНЯТЬ!
  system.stateVersion = "26.11";
}
