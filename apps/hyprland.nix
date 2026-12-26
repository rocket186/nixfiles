{
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false;

    configType = "hyprlang";

    settings = {
      general = {
        border_size = 0;
        gaps_in = 0;
        gaps_out = 0;
      };

      decoration = {
        rounding = 0;
        shadow.enabled = false;
      };
    };
  };
}
