{ config, pkgs, ... }:
{
    imports = [
	./hardware-configuration.nix
	../../modules/nixos/audio.nix
	../../modules/nixos/bluetooth.nix
	../../modules/nixos/boot.nix
	../../modules/nixos/desktop.nix
	../../modules/nixos/fonts.nix
	../../modules/nixos/networking.nix
	../../modules/nixos/users.nix 
    ];

    hardware.graphics = {
	enable = true;
	extraPackages = with pkgs; [
	    intel-media-driver
	    intel-vaapi-driver
	    vulkan-loader
	];
    };


    networking.hostName = "nixos-thinkpad";
    time.timeZone = "Europe/Amsterdam";

    nix.settings.experimental-features = [ "nix-command" "flakes" ];

    system.stateVersion = "26.05";
}
