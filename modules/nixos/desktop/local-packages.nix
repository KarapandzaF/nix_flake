{ pkgs, sourceRoot }:
let
  source = name:
    builtins.path {
      path = builtins.toPath "${sourceRoot}/${name}";
      inherit name;
    };
in
rec {
  dwl = pkgs.dwl.overrideAttrs (old: {
    src = source "dwl";
    buildInputs = (old.buildInputs or [ ]) ++ [
      pkgs.wayland-protocols
      pkgs.fcft
      pkgs.libdrm
    ];
  });

  mew = pkgs.mew.overrideAttrs (_old: {
    src = source "mew";
  });

  ministat = pkgs.stdenv.mkDerivation {
    pname = "ministat";
    version = "unstable";
    src = source "ministat";
    buildInputs = [ pkgs.alsa-lib ];

    installPhase = ''
      make install PREFIX=$out DESTDIR=""
    '';
  };
}
