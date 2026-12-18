{ pkgs, lib, ... }:
lib.map (f: pkgs.callPackage (import f) { }) [
  ./1.0.5.nix
  ./1.2.0.nix
  ./1.2.1.nix
]
