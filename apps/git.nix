{ config, pkgs, ... }:
{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Sam Peel";
        email = "samuelpeel541@gmail.com";
      };

      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      safe.directory = "/etc/nixos";
    };
  };

  programs.gh.enable = true;
}
