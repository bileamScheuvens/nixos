# Moonshine game streaming, reachable over ZeroTier only.
{
  config,
  lib,
  pkgs,
  ...
}:

let
  user = "bileam"; # your existing login user
  moonshine_if = "moonshine_if"; # fixed name so the firewall can refer to it
  steam = lib.getExe config.programs.steam.package;
in
{
  # nixpkgs.config.allowUnfreePredicate =
  #   pkg:
  #   builtins.elem (lib.getName pkg) [
  #     "zerotierone"
  #     "steam"
  #     "steam-unwrapped"
  #   ];
  #
  # ZeroTier reads "<network id>=<interface name>" from this file.
  # systemd.tmpfiles.rules = [
  #   "d /var/lib/zerotier-one 0700 root root -"
  #   "L+ /var/lib/zerotier-one/devicemap - - - - ${pkgs.writeText "zt-devicemap" "${networkId}=${ztInterface}\n"}"
  # ];

  services.moonshine = {
    enable = true;
    inherit user;
    # Ports are opened on the ZeroTier interface and nowhere else.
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
