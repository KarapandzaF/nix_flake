{ pkgs, ... }:
{
    users.users.karapandza = {
	isNormalUser = true;
	extraGroups = [ "wheel" "video" "networkmanager" ];
	packages = with pkgs; [
	    tree
	];
    };

    environment.sessionVariables.PATH = [
	"$HOME/.local/bin"
	"$HOME/.local/share/cargo/bin"
	"$HOME/.local/execs"
    ];

    nixpkgs.config.allowUnfree = true;
}
