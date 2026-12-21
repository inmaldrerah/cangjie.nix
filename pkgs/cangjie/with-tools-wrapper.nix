{
  stdenv,
  lib,
  cangjie-all-unwrapped,
  cangjie-stdx,
  makeWrapper,
  buildFHSEnv,
}:

let
  fhsenv =
    (buildFHSEnv {
      name = "cangjie-env";
      targetPkgs =
        pkgs: with pkgs; [
          glibc
          binutils
          gccNGPackages_15.libgcc
        ];
    }).fhsenv;
  # cjc only uses --sysroot for crt files, so 1.2.0 links need the sysroot libs
  # (libstdc++, libgcc_s) on the linker search path explicitly
  libFlags = lib.optionalString (lib.versionAtLeast cangjie-all-unwrapped.version "1.2")
    " --link-options=-L${fhsenv}/usr/lib64";
  # produced binaries resolve libc via the fhsenv RPATH, so the hardcoded /lib64
  # interpreter kills them once the host loader drifts to a newer glibc; ld takes
  # the last -dynamic-linker and --link-options land after the built-in one
  ldsoFlags = " --link-options=--dynamic-linker=${fhsenv}/usr/lib64/ld-linux-x86-64.so.2";
in
stdenv.mkDerivation {
  pname = "cangjie-with-tools";
  version = cangjie-all-unwrapped.version;
  nativeBuildInputs = [ makeWrapper ];
  dontUnpack = true;
  postInstall = ''
    mkdir -p $out/bin
    for file in ${cangjie-all-unwrapped}/bin/*; do
      if [ -f "$file" ]; then
        filename=$(basename "$file")
        if [ $filename != "cjc" -a $filename != "cjpm" ]; then
          ln -sf "$file" "$out/bin/$filename"
        fi
      fi
    done
    makeWrapper ${cangjie-all-unwrapped}/bin/cjc $out/bin/cjc \
      --prefix PATH : "${fhsenv}/bin" \
      --add-flags "--sysroot ${fhsenv}${libFlags}${ldsoFlags}"
    makeWrapper ${cangjie-all-unwrapped}/bin/cjpm $out/bin/cjpm \
      --prefix PATH : "$out/bin" \
      --set-default CANGJIE_STDX_PATH "${cangjie-stdx}/static/stdx"
  '';
}
