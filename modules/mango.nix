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
  # systemd.user.services.waybar.wantedBy = [ "graphical-session.target" ];
  services.displayManager.ly = {
    enable = true;
    settings = {
      setup_cmd = "${pkgs.ly}/etc/setup.sh";
      animation = "colormix";
    };
  };
  # services.greetd = {
  #   enable = true;
  #   settings.default_session = {
  #     command = "${pkgs.tuigreet}/bin/tuigreet --cmd 'uwsm start -F -- /run/current-system/sw/bin/mango'";
  #     user = "bileam";
  #
  #   };
  # };
}
