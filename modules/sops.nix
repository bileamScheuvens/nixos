{ config, inputs, ... }:

let
  keyfile = "/var/lib/sops/age/keys.txt";
in
{
  imports = [
    inputs.sops-nix.nixosModules.sops
  ];

  environment.sessionVariables = {
    SOPS_AGE_KEY_FILE = keyfile;
  };
  sops = {
    defaultSopsFile = ../secrets/secrets.yaml;
    age.keyFile = keyfile;
    age.generateKey = true;
    secrets.home_ssid = { };
    secrets.wifi_relay = { };
    secrets.syncthing_pw = { };
    templates."wifi_env".content = ''
      WIFI_SSID=${config.sops.placeholder.home_ssid}
      WIFI_RELAY=${config.sops.placeholder.wifi_relay}
    '';
  };
}
