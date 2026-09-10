{
  stdenv,
  lib,
  cangjie-unwrapped,
  makeWrapper,
  buildFHSEnv,
}:

let
  fhsenv =
    (buildFHSEnv {
      name = "cangjie-env";
      targetPkgs =
        pkgs: with pkgs; [
          binutils
          glibc
          gccNGPackages_15.libgcc
        ];
    }).fhsenv;
  # cjc only uses --sysroot for crt files, so 1.2.0 links need the sysroot libs
  # (libstdc++, libgcc_s) on the linker search path explicitly
  libFlags = lib.optionalString (lib.versionAtLeast cangjie-unwrapped.version "1.2")
    " --link-options=-L${fhsenv}/usr/lib64";
in
stdenv.mkDerivation {
  pname = "cangjie";
  version = cangjie-unwrapped.version;
  nativeBuildInputs = [ makeWrapper ];
  dontUnpack = true;
  postInstall = ''
    mkdir -p $out/bin
    ln -sf ${cangjie-unwrapped}/bin/cjc-frontend $out/bin/cjc-frontend
    makeWrapper ${cangjie-unwrapped}/bin/cjc $out/bin/cjc \
      --prefix PATH : "${fhsenv}/bin" \
      --add-flags "--sysroot ${fhsenv}${libFlags}"
  '';
}
