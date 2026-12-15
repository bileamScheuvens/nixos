{
  config,
  lib,
  pkgs,
  ...
}:

let
  user = "bileam"; # your existing login user
  moonshine_if = "moonshine_if"; # fixed name so the firewall can refer to it
  networkId = "2873fd00f2e140a6"; # 16 hex digits from ZeroTier Central
  steam = lib.getExe config.programs.steam.package;
in
{

  systemd.tmpfiles.rules = [
    "L+ /var/lib/zerotier-one/devicemap - - - - ${pkgs.writeText "zt-devicemap" "${networkId}=${moonshine_if}\n"}"
  ];
  networking.firewall.interfaces.${moonshine_if}.allowedUDPPorts = [ 5353 ];
  services.moonshine = {
    enable = true;
    inherit user;
    firewallInterfaces = [ moonshine_if ];
    extraPackages = [ config.programs.steam.package ];
    settings = {
      name = config.networking.hostName;
      application = [
        {
          title = "Steam";
          command = [
            steam
            # "-steamos3"
            "steam://open/bigpicture"
          ];
          steam_integration = true;
        }
      ];
      application_scanner = [
        {
          type = "steam";
          library = "$HOME/.local/share/Steam";
          command = [
            steam
            "-steamos3"
            # "-bigpicture"
            "steam://rungameid/{game_id}"
          ];
        }
      ];
    };
  };
}
