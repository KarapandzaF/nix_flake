{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../profiles/base.nix
    ../../profiles/graphical.nix
    ../../modules/nixos/nvidia.nix
  ];

  networking.hostName = "desktop";
  system.stateVersion = "26.05";
}
