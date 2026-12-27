{ name, pkgs, ... }:

pkgs.writeShellApplication {
  name = name;
  text = ''
    nixos-rebuild build --flake .
  '';
}
