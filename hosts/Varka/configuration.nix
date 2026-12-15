{
  config,
  pkgs,
  ...
}:
{
  boot.loader.grub.enable = false;
  boot.loader.generic-extlinux-compatible.enable = true;

  networking = {
    hostName = "Varka";
    networkmanager.enable = false;
    wireless = {
      enable = true;
      secretsFile = config.sops.templates."wifi_env".path;
      networks."Blaues Haus" = {
        pskRaw = "ext:WIFI_PSK";
      };

      extraConfig = "country=DE";
    };
  };

  services.zerotierone = {
    enable = true;
    joinNetworks = [
      "2873fd00f2e140a6"
    ];
  };

  time.timeZone = "Europe/Berlin";

  imports = [ ./hardware-configuration.nix ];
  swapDevices = [ { device = "/var/lib/swapfile"; } ];

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  services.openssh.enable = true;

  users.users.nixos = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPxn6PiHasxGXdjJYhxMpQtPhqIKrn67Yl8QLYlTVrue Athenai"
    ];
  };
  security.sudo.wheelNeedsPassword = false;

  environment.systemPackages = with pkgs; [
    neovim
    wget
    git
    sops
    wakeonlan
    zoxide
    direnv
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
    "cgroups"
  ];

  environment.variables = {
    EDITOR = "nvim";
    SYSTEM_EDITOR = "nvim";
  };

  system.stateVersion = "25.11"; # Did you read the comment?

}
