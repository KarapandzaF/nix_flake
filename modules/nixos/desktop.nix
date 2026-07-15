{ config, pkgs, ... }:
let
    dwlPkgs = import ./dwl.nix { inherit pkgs; };
in
{
    programs.dconf.enable = true;
    services.displayManager.ly.enable = true;
    services.displayManager.sessionPackages = [ dwlPkgs.session ];

    services.xserver.xkb = {
	layout = "eu";
	options = "caps:escape";
    };

    console.useXkbConfig = true;

    environment.variables = {
	XKB_DEFAULT_LAYOUT = config.services.xserver.xkb.layout;
	XKB_DEFAULT_OPTIONS = config.services.xserver.xkb.options;
    };

    programs.thunar.enable = true;
    programs.xfconf.enable = true;
    services.tumbler.enable = true;

    environment.systemPackages = with pkgs; [
	neovim
	wget
	wayland
	xwayland
	wlroots
	dwlPkgs.dwl
	dwlPkgs.ministat
	dwlPkgs.mew
    ];
}
