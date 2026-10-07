{ config, pkgs, inputs, ... }:

{

    home.username = "karapandza";
    home.homeDirectory = "/home/karapandza";
    home.stateVersion = "26.05";

    # --- Dotfiles / linked files ---
    home.file = {
	".config/fastfetch".source = "${config.home.homeDirectory}/src/dots/fastfetch";
	".config/foot".source = "${config.home.homeDirectory}/src/dots/foot";
	".config/lf".source = "${config.home.homeDirectory}/src/dots/lf";
	".local/bin".source = "${config.home.homeDirectory}/src/dots/scripts";
	".config/swayimg".source = "${config.home.homeDirectory}/src/dots/swayimg";
	".config/mako".source = "${config.home.homeDirectory}/src/dots/mako";
	".config/nvim".source = "${config.home.homeDirectory}/src/dots/nvim";
	".config/zathura".source = "${config.home.homeDirectory}/src/dots/zathura";
	".zshrc".source = "${config.home.homeDirectory}/src/dots/zsh/.zshrc";
	".local/share/themes/minidark".source = "${config.home.homeDirectory}/src/dots/minidark";
    };


    # --- Theming ---
    gtk = {
	enable = true;
	theme = {
	    name = "minidark";
	};
	iconTheme = {
	    name = "Papirus-Dark";
	    package = pkgs.papirus-icon-theme;
	};
    };

    home.pointerCursor = {
	name = "Bibata-Modern-Ice";
	package = pkgs.bibata-cursors;
	size = 24;
    };

    # --- Packages (user-level tools/apps) ---
    home.packages = with pkgs; [
	btop
	git
	fastfetch
	lf
	mako
	foot
	wbg
	vesktop
	unzip
	nodejs
	libnotify
	ripgrep
	pulseaudio
	cliphist
	wl-clipboard
	grim
	slurp
	wayfreeze
	networkmanagerapplet
	brightnessctl
	imagemagick
	clang-tools
	pyright
	lua-language-server
	zathura
	swayimg
	inputs.helium.packages.${system}.default
	obsidian
	mpd
	rmpc 
	llvmPackages.clang
	tree-sitter
	cmake
	neocmakelsp
	ninja
	gnumake
	bluetuith
    ];

    # --- Programs with their own module options ---
    programs.zsh.enable = true;

    xdg.userDirs = {
	enable = true;
	createDirectories = true;
    };

    xdg.desktopEntries = {
	nvim = {
	    name = "Neovim";
	    genericName = "Text Editor";
	    exec = "foot nvim %F";
	    terminal = false;
	    type = "Application";
	    categories = [ "Utility" "TextEditor" "Development" ];
	};
    };

    xdg.mimeApps = {
	enable = true;
	defaultApplications = {
	    "text/plain" = "nvim.desktop";
	    "text/x-csrc" = "nvim.desktop";
	    "text/x-chdr" = "nvim.desktop";
	    "text/x-python" = "nvim.desktop";
	    "text/x-shellscript" = "nvim.desktop";
	    "application/x-shellscript" = "nvim.desktop";
	    "text/markdown" = "nvim.desktop";
	    "application/json" = "nvim.desktop";
	    "text/x-log" = "nvim.desktop";
	};
    };
}
