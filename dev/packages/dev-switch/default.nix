{
  name,
  pkgs,
  ...
}:
pkgs.writeShellApplication {
  name = name;
  runtimeInputs = [
    pkgs.git
    pkgs.nixos-rebuild
  ];
  text = ''
    nixos-rebuild switch --flake . --sudo
  '';
}
