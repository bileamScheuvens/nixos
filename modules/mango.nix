{ pkgs, ... }:
{
  programs.uwsm = {
    enable = true;
    waylandCompositors.mango = {
      prettyName = "Mango";
      binPath = "/run/current-system/sw/bin/mango";
    };
  };
  programs.mango.enable = true;
  programs.waybar.enable = true;
  services.displayManager.ly = {
    enable = true;
    settings = {
      setup_cmd = "${pkgs.ly}/etc/setup.sh";
      animation = "colormix";
      colormix_col1 = "0x0011111B";
      colormix_col2 = "0x0011111B";
      colormix_col3 = "0x00CBA6F7";
    };
  };

  # console scheme mocha
  console.colors = [
    "1e1e2e"
    "f38ba8"
    "a6e3a1"
    "f9e2af"
    "89b4fa"
    "f5c2e7"
    "94e2d5"
    "bac2de"
    "585b70"
    "f38ba8"
    "a6e3a1"
    "f9e2af"
    "89b4fa"
    "f5c2e7"
    "94e2d5"
    "a6adc8"
  ];
}
