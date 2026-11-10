{ ... }:
{
  programs.uwsm.enable = true;
  programs.mango.enable = true;
  programs.waybar.enable = true;
  systemd.user.services.waybar.wantedBy = [ "graphical-session.target" ];
  services.displayManager.ly.enable = true;
}
