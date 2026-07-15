{ pkgs, ... }:
rec {
    
    dwl = pkgs.dwl.overrideAttrs (old: {
        src = /home/karapandza/src/dwl;
        buildInputs = (old.buildInputs or [ ]) ++ [
            pkgs.wayland-protocols
            pkgs.fcft
            pkgs.libdrm
        ];
    });

    mew = pkgs.mew.overrideAttrs (old: {
        src = /home/karapandza/src/mew;
    });

    ministat = pkgs.stdenv.mkDerivation {
        pname = "ministat";
        version = "unstable";
        src = /home/karapandza/src/ministat;
        buildInputs = [ pkgs.alsa-lib ];
        installPhase = ''
            make install PREFIX=$out DESTDIR=""
        '';
    };

    session = pkgs.runCommand "dwl-session"
    {
      passthru.providedSessions = [ "dwl" ];
    } ''
    mkdir -p $out/share/wayland-sessions
    cat > $out/share/wayland-sessions/dwl.desktop <<EOF
    [Desktop Entry]
    Name=dwl
    Comment=dwl - dynamic window manager for Wayland
    Exec=/bin/sh -c '${ministat}/bin/ministat | ${dwl}/bin/dwl'
    Type=Application
    EOF
    '';
}
