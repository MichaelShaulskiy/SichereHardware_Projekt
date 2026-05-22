{ config, pkgs, lib, ... }:

let
  secrets = import ./env.nix;
in
{
  imports = [
    <nixpkgs/nixos/modules/installer/sd-card/sd-image-aarch64.nix>
  ];

  sdImage.imageName = "nixos-raspberry-pi3.img";

  boot.loader.grub.enable = false;
  boot.loader.generic-extlinux-compatible.enable = true;

  networking.hostName = "shwpi";
  networking.wireless = {
    enable = true;
    networks = {
      "${secrets.wlanName}".psk = secrets.wlanPasswort;
    };
  };

  services.openssh = {
    enable = true;
    settings.PasswordAuthentication = true;
  };

 users.users = {
    root.password = secrets.rootPasswort;
 };
  users.users.mshau = {
    isNormalUser = true;
    password = secrets.userPasswort; 
    extraGroups = [ "wheel" "networkmanager" ];
  };

  zramSwap.enable = true;
  system.stateVersion = "25.05";
}