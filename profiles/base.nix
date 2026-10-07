{ ... }:
{
  imports = [
    ../modules/nixos/boot.nix
    ../modules/nixos/networking.nix
    ../modules/nixos/users.nix
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  time.timeZone = "Europe/Berlin";
}
