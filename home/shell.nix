{ config, pkgs, ... }:

{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting ""
      if test -f ~/.cache/wal/sequences
        cat ~/.cache/wal/sequences
      end
      fastfetch
    '';
    shellAliases = {
      ls = "eza --icons";
      ll = "eza -la --icons --git";
      tree = "eza --tree --icons";
      cat = "bat";
      cd = "z";
      n = "nvim";
      ff = "fastfetch";
    };
  };

  # Красивое приглашение командной строки
  programs.starship = {
    enable = true;
    enableFishIntegration = true;
  };

  # Умный cd (запоминает частые папки)
  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
  };

  # Нечёткий поиск по истории и файлам (Ctrl+R, Ctrl+T)
  programs.fzf = {
    enable = true;
    enableFishIntegration = true;
  };
}
