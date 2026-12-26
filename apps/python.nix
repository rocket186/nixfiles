{ configs, pkgs, ... }:
{
  home.packages = [
    (pkgs.python312.withPackages (ps: with ps; [
      # ipykernel
      # jupyter-client
      # jupyterlab
      matplotlib
      # notebook
      numpy
      pandas
      pip
      # seaborn
      # torch
    ]))
  ];
}

