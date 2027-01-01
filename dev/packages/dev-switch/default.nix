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
    path=$(nixos-rebuild build --flake .)
    run0 nixos-rebuild switch --store-path "$path"
  '';
}
