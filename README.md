# Nix flake
![text](/assets/image.png)

This is a collection of my personal nix flakes for my machines! 

## Usage
Create a host in /hosts and import the individual modules as needed into a default.nix file and finally create an entry in flake.nix. These files are ment to be used with my other dotfiles. Simply clone them into your home directory.
*Critical:* dwl.nix has hardcoded paths to search for source files. This will be fixed at some point once I find a better solution.

