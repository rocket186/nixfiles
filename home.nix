{ config, pkgs, lib, ... }:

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

  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
    "sublimetext4"
  ];

  home.packages = with pkgs; [
    gcc
    gdb
    htop
    libreoffice
    nasm
    sublime4
  ];

  # programs.git.enable = true;
  programs.bash.enable = true;

  programs.home-manager.enable = true;
}

