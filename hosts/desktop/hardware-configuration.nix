# Placeholder so the desktop host is a complete flake before installation.
# ./scripts/install-host replaces this file with the configuration generated
# for the actual desktop hardware and mounted filesystems.
{ lib, ... }:
{
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
}
