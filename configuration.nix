{ config, lib, pkgs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  
  # Use Docker for NixOS-managed OCI containers and Compose stacks.
  virtualisation = {
    docker = {
      enable = true;
      logDriver = "local";
      daemon.settings."log-opts" = {
        "max-size" = "10m";
        "max-file" = "3";
      };
    };

  };

  # Compressed in-memory swap avoids writing swapped secrets to the unencrypted
  # root filesystem. The limit is 50% of physical memory.
  zramSwap = {
    enable = true;
    memoryPercent = 50;
  };
  
  # Networking
  networking = {
    firewall.enable = false;
    hostName = "hephaestus";
    interfaces = {
      enp1s0 = {
        useDHCP = false;
        ipv4.addresses = [ {
          address = "192.168.10.167";
          prefixLength = 24;
        } ];
      };
    };
    defaultGateway = "192.168.10.1";
    nameservers = [ "192.168.10.1" ];
  };

  # Default user account
  users.users.calebh = {
    isNormalUser = true;
    description = "Caleb Husovich";
    extraGroups = [ "networkmanager" "wheel" "docker" ];
    packages = with pkgs; [ ];
    initialPassword = "password";
   };

  system.stateVersion = "25.05";
}
