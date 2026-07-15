{
    description = "NixOS + Home Manager config";

    inputs = {
	nixpkgs.url = "nixpkgs/nixos-26.05";

	home-manager = {
	    url = "github:nix-community/home-manager/release-26.05";
	    inputs.nixpkgs.follows = "nixpkgs";
	};

	helium = {
	    url= "github:oxcl/nix-flake-helium-browser";
	    inputs.nixpkgs.follows = "nixpkgs";
	};
    };

    outputs = { self, nixpkgs, home-manager,  helium, ... }@inputs: {
	nixosConfigurations.thinkpad-T460s = nixpkgs.lib.nixosSystem {
	    system = "x86_64-linux";
	    modules = [
		./hosts/thinkpad-T460s
		home-manager.nixosModules.home-manager
		{
		    home-manager = {
			useGlobalPkgs = true;
			useUserPackages = true;
			extraSpecialArgs = { inherit inputs; };
			users.karapandza = import ./modules/home-manager/home.nix;
			backupFileExtension = "backup";
		    };
		}
	    ];
	};
    };
}
