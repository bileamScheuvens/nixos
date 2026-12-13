# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ pkgs, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    ../shared_configuration.nix
  ];

  # set hostname
  networking = {
    interfaces.enp4s0.wakeOnLan.enable = true;
    hostName = "Athenai";
    firewall.allowedTCPPorts = [
      25565
    ];
  };

  # Cryptsetup
  boot.initrd.luks = {
    devices = {
      root = {
        device = "/dev/disk/by-uuid/c82ab6ec-cc3d-46f1-ac62-3f4dba647079";
        keyFileTimeout = 5;
      };
    };
  };

  nix.settings = {
    max-jobs = 4;
    cores = 6;
  };

  systemd.services.nix-daemon.serviceConfig = {
    MemoryMax = "48G";
    MemorySwapMax = "8G";
  };

  environment.systemPackages = with pkgs; [
    ferium
    prismlauncher
  ];

}
