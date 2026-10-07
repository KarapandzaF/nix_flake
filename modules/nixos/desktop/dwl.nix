{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.karapandza.dwl;

  localPkgs =
    if cfg.local.enable then
      import ./local-packages.nix {
        inherit pkgs;
        sourceRoot = cfg.local.sourceRoot;
      }
    else
      null;

  dwlPackage = if cfg.local.enable then localPkgs.dwl else pkgs.dwl;

  session = pkgs.runCommand "dwl-session" {
    passthru.providedSessions = [ "dwl" ];
  } ''
    mkdir -p $out/share/wayland-sessions
    cat > $out/share/wayland-sessions/dwl.desktop <<EOF_SESSION
    [Desktop Entry]
    Name=dwl
    Comment=dwl - dynamic window manager for Wayland
    Exec=${
      if cfg.local.enable then
        "/bin/sh -c '${localPkgs.ministat}/bin/ministat | ${dwlPackage}/bin/dwl'"
      else
        "${dwlPackage}/bin/dwl"
    }
    Type=Application
    EOF_SESSION
  '';
in
{
  options.karapandza.dwl.local = {
    enable = lib.mkEnableOption "the locally patched dwl/mew/ministat sources";

    sourceRoot = lib.mkOption {
      type = lib.types.str;
      default = "/home/karapandza/src";
      description = "Directory containing dwl/, mew/, and ministat/ source trees.";
    };
  };

  config = {
    programs.dconf.enable = true;

    services.displayManager.ly.enable = true;
    services.displayManager.sessionPackages = [ session ];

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

    environment.systemPackages =
      (with pkgs; [
        neovim
        wget
        wayland
        xwayland
        wlroots
        dwlPackage
      ])
      ++ lib.optionals cfg.local.enable [
        localPkgs.ministat
        localPkgs.mew
      ];
  };
}
