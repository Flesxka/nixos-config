{ config, pkgs, ... }:

{
  programs.fastfetch = {
    enable = true;
    settings = {
      "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";
      logo = {
        type = "small";
        padding = { top = 1; right = 3; left = 1; };
      };
      display = {
        separator = "  ";
        color = { keys = "blue"; title = "cyan"; };
      };
      modules = [
        "title"
        { type = "custom"; format = "──────────────────────"; }
        { type = "os";       key = " OS"; }
        { type = "kernel";   key = " Kernel"; }
        { type = "uptime";   key = " Uptime"; }
        { type = "packages"; key = "󰏖 Pkgs"; }
        { type = "shell";    key = " Shell"; }
        { type = "wm";       key = " DE/WM"; }
        { type = "terminal"; key = " Term"; }
        { type = "cpu";      key = " CPU"; showPeCoreCount = false; }
        { type = "gpu";      key = "󰢮 GPU"; }
        { type = "memory";   key = " RAM"; }
        "break"
        { type = "colors"; symbol = "circle"; }
      ];
    };
  };
}
