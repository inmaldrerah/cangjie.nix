{ pkgs, ... }:
{
  cjver = "1.2.1";
  patchLLVM = true;
  patchTinytoml = true;
  cjdbDisablePython = false;
  cjsrcs = [
    (pkgs.fetchgit {
      name = "cangjie_compiler";
      url = "https://gitcode.com/Cangjie/cangjie_compiler.git";
      rev = "v1.2.1";
      hash = "sha256-kmxOhMpTFPQXU6Q29H0mtAZ5IcgndooIhdfbGr5UZjA=";
    })
    (pkgs.fetchgit {
      name = "cangjie_runtime";
      url = "https://gitcode.com/Cangjie/cangjie_runtime.git";
      rev = "v1.2.1";
      hash = "sha256-nBEuQa4prgZ8XOVQZ1yW87uCXD8gayt+EN6MHIRmdWw=";
    })
    (pkgs.fetchgit {
      name = "cangjie_tools";
      url = "https://gitcode.com/Cangjie/cangjie_tools.git";
      rev = "v1.2.1";
      hash = "sha256-pJjNirU5HNlpJV+WhJtnMGoem0tziGN3N5UhUL1B7I0=";
    })
    (pkgs.fetchgit {
      name = "cangjie_stdx";
      url = "https://gitcode.com/Cangjie/cangjie_stdx.git";
      rev = "v1.2.1";
      hash = "sha256-hjQwZbvhsm5zvlpkLErXe8NrKP+itDRwH0vDEgA1En4=";
    })
    (pkgs.fetchgit {
      name = "flatbuffers";
      url = "https://gitcode.com/openharmony/third_party_flatbuffers.git";
      rev = "c3e4d69cbd5950e43f775ba76eadb30750d6e0b7";
      hash = "sha256-kzNe4XB3IeXZXC0WZzEJ832njiZ0tJsipWNuiO1UA1A=";
    })
    (pkgs.fetchgit {
      name = "llvm-project";
      url = "https://gitee.com/openharmony/third_party_llvm-project.git";
      rev = "5c68a1cb123161b54b72ce90e7975d95a8eaf2a4";
      hash = "sha256-kqF3l2RdTvTxUy71YCjUDsv/zTlmzoGyZB+DkzTps0g=";
    })
    (pkgs.fetchgit {
      name = "tinytoml";
      url = "https://gitcode.com/src-openeuler/tinytoml.git";
      rev = "openEuler-24.03-LTS-SP1";
      hash = "sha256-ldnK4RUO/HjHCQaZ7IDBk5T8spoPGKMuZIVLWGAybWE=";
    })
    (pkgs.fetchgit {
      name = "libboundscheck";
      url = "https://gitee.com/openharmony/third_party_bounds_checking_function.git";
      rev = "OpenHarmony-v6.0-Release";
      hash = "sha256-MmtvcYH9nIXp0iOE8Meog5+uxwYaBSsR2e4M/BYpnnU=";
    })
    (pkgs.fetchgit {
      name = "libxml2";
      url = "https://gitcode.com/openharmony/third_party_libxml2.git";
      rev = "OpenHarmony-v6.0-Release";
      hash = "sha256-33GianhqLC47MuIKmmTVndEUxT31IzR8bMxWOKShvyo=";
    })
    (pkgs.fetchgit {
      name = "flatbuffers-release";
      url = "https://gitcode.com/openharmony/third_party_flatbuffers.git";
      rev = "8355307828c7a6bc6bae9d2dba48ad3ab0b5ff2d";
      hash = "sha256-v+UFto9LC+P06OkgmQ4AuG9FRx8v4UL4YvT5z/NB16s=";
    })
    (pkgs.fetchgit {
      name = "pcre2";
      url = "https://gitee.com/openharmony/third_party_pcre2.git";
      rev = "OpenHarmony-v6.0-Release";
      hash = "sha256-dQzN/3+nskR1J7UWGw6u5AxbgSbzh+7HS/KrgmEBUSw=";
    })
    (pkgs.fetchgit {
      name = "zlib";
      url = "https://gitee.com/openharmony/third_party_zlib.git";
      rev = "OpenHarmony-v6.0-Release";
      hash = "sha256-wt3iXDb/Dq+KbMjeCYMYuDOtG6iKEDiWsekN99FvyDo=";
    })
    (pkgs.fetchgit {
      name = "json";
      url = "https://gitcode.com/openharmony/third_party_json.git";
      rev = "OpenHarmony-v6.0-Release";
      hash = "sha256-X/OIrpUnjOmqGd4/EZGTOpwrU8Te2e1aRuibW+p2uOk=";
    })
    (pkgs.fetchgit {
      name = "sqlite3";
      url = "https://gitcode.com/openharmony/third_party_sqlite.git";
      rev = "OpenHarmony-v6.0-Release";
      hash = "sha256-3y1tORl7ruc3Lg1DhChsANTDvIdgR8y6PqRYJjR0Bgk=";
    })
    (pkgs.fetchgit {
      name = "libuv";
      url = "https://gitcode.com/libuv/libuv.git";
      rev = "v1.48.0";
      hash = "sha256-U68BmIQNpmIy3prS7LkYl+wvDJQNikoeFiKh50yQFoA=";
    })
  ];
}
