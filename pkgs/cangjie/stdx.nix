{
  cjver,
  cjsrcs,
  pkgs,
  lib,
  libedit,
  libxcrypt,
  openssl,
  ncurses6,
  cangjie,
  cangjie-unwrapped,
  useFlatbuffers ? (cjver >= "1.1"),
  ...
}:
pkgs.llvmPackages.stdenv.mkDerivation {
  pname = "cangjie-stdx";
  version = cjver;
  srcs = builtins.filter (
    x:
    builtins.elem x.name (
      [
        "cangjie_compiler"
        "cangjie_stdx"
        "libboundscheck"
        "zlib"
      ]
      ++ (lib.optional useFlatbuffers "flatbuffers")
    )
  ) cjsrcs;
  sourceRoot = ".";
  buildInputs = [
    libedit
    libxcrypt
    openssl
    ncurses6
  ]
  # 1.2.0 links macro libs with crt objects, which only the FHS-wrapped cjc finds
  ++ (if cjver >= "1.2" then [ cangjie ] else [ cangjie-unwrapped ]);
  nativeBuildInputs = with pkgs; [
    cmake
    ninja
    python3
    git
  ];
  postPatch = ''
    sed -i -e 's/-Werror/-Wno-error/g' cangjie_stdx/build/common/linux_toolchain.cmake
    sed -i -e 's|third_party/boundscheck-[^)/]\+|third_party/boundscheck|g' cangjie_stdx/CMakeLists.txt
    sed -i -e 's|third_party/boundscheck-[^)/]\+|third_party/boundscheck|g' cangjie_stdx/src/CMakeLists.txt
    # Find all .cpp and .hpp/.h files and add <stdint.h> if required
    grep -rlE --include="*.cpp" --include="*.hpp" --include="*.h" \
      -e '(u?int|float)(_fast|_least|max|ptr)?[0-9]*_(t|min|max)' . \
      > /tmp/needs_stdint 2>/dev/null || true
    while IFS= read -r f; do
      if ! grep -q -i -E '#include <(stdint.h|cstdint)>' "$f"; then
        sed -i -e "1i #include <stdint.h>\n" "$f"
      fi
    done < /tmp/needs_stdint
    mkdir -p cangjie_stdx/third_party
    ln -s ../../libboundscheck cangjie_stdx/third_party/boundscheck
    ln -s ../../zlib cangjie_stdx/third_party/zlib
  ''
  + (lib.optionalString useFlatbuffers ''
    ln -s ../../flatbuffers cangjie_stdx/third_party/flatbuffers
  '');
  dontConfigure = true;
  buildPhase = ''
    export WORKSPACE=$PWD
    export CMAKE_PREFIX_PATH=${libedit}:${ncurses6}
    mkdir chir
    cd cangjie_stdx
    python3 build.py clean
    python3 build.py build -t release "--include=$WORKSPACE/cangjie_compiler/include" \
      "--build-args=--save-temps=$WORKSPACE/chir"
    python3 build.py install
    export CANGJIE_STDX_PATH=$WORKSPACE/cangjie_stdx/target/linux_''${ARCH}_cjnative/static/stdx
    cd -
  '';
  installPhase = ''
    cp -R cangjie_stdx/target/linux_''${ARCH}_cjnative $out
    mkdir -p $out/chir/stdx
    cp chir/*.chir $out/chir/stdx
  '';
  ARCH = "x86_64";
  SDK_NAME = "linux-x64";
  CANGJIE_VERSION = cjver;
  STDX_VERSION = "1";
  OPENSSL_PATH = "${openssl.out}/lib";
  CANGJIE_HOME = "${cangjie-unwrapped}";
}
