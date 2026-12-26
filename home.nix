{ config, pkgs, ... }:

{
  home.username = "rocket";
  home.homeDirectory = "/home/rocket";

  home.stateVersion = "26.11";

  imports = [
    ./apps/bash.nix
    ./apps/git.nix
    ./apps/gtk.nix
    # ./apps/hyprland.nix
    ./apps/python.nix
    ./apps/tmux.nix
    ./apps/vim.nix
  ];

  home.packages = with pkgs; [
    gcc
    gdb
    htop
    libreoffice
    nasm
    # sublime4
    wget
  ];

  programs.git.enable = true;
  programs.bash.enable = true;

  programs.home-manager.enable = true;
}

