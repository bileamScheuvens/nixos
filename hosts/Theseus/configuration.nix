# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ pkgs, ... }:

{
  services.fwupd.enable = true;
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    ../shared_configuration.nix
  ];

  # set hostname
  networking.hostName = "Theseus"; # Define your hostname.

  nix.settings = {
    max-jobs = 2;
    cores = 6;
  };

  systemd.services.nix-daemon.serviceConfig = {
    MemoryMax = "24G";
    MemorySwapMax = "4G";
  };

  environment.systemPackages = with pkgs; [
    linuxKernel.packages.linux_xanmod_latest.framework-laptop-kmod
    wakeonlan
    moonlight-qt
  ];

}
