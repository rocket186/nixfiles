#!/usr/bin/env bash

mkcd() { 
  mkdir $1; 
  cd $1; 
}

gitpush() {
  git add .;
  git commit -m "$1";
  git push;
}

cleangens() {
  sudo nix-env --profile /nix/var/nix/profiles/system --delete-generations +3
  sudo nix-collect-garbage -d
  sudo /run/current-system/bin/switch-to-configuration boot
  sudo nix-env --profile /nix/var/nix/profiles/system --list-generations
}

