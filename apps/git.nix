{ config, pkgs, ... }:
{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Sam Peel";
        email = "61523362+rocket186@users.noreply.github.com";
      };

      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      safe.directory = "/etc/nixos";
    };
  };

  programs.gh.enable = true;
}
