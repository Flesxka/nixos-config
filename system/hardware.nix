{ config, pkgs, ... }:

{
  # Прошивки и микрокод Intel
  hardware.cpu.intel.updateMicrocode = true;

  # Графика (Intel Arrow Lake-P + NVIDIA RTX 5060 Laptop)
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [ intel-media-driver ];
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  services.libinput.touchpad.naturalScrolling = true;

  hardware.nvidia = {
    modesetting.enable = true;
    open = true; # открытые модули ядра для RTX 50xx (Blackwell)
    powerManagement.enable = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;

    # Гибридный режим PRIME Offload (Bus ID из твоего lspci)
    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true; # даёт команду nvidia-offload
      };
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };

  # Звук (PipeWire)
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Питание, охлаждение и Bluetooth
  services.thermald.enable = true;
  services.power-profiles-daemon.enable = true;
  hardware.bluetooth.enable = true;
}
