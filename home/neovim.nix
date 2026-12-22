{ config, pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    # LSP-серверы и зависимости для LazyVim + NixOS
    extraPackages = with pkgs; [
      # NixOS интеграция (автодополнение опций, проверка ошибок, форматирование)
      nil
      nixd
      nixfmt

      # Общие зависимости для плагинов LazyVim (Telescope, Treesitter и др.)
      lua-language-server
      stylua
      ripgrep
      fd
      gcc
      gnumake
      unzip
      curl
      git
      tree-sitter
    ];
  };
}
