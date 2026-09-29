{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:

{
  # https://devenv.sh/basics/
  env.GREET = "devenv";

  packages = with pkgs; [
    nixfmt
  ];

  languages.nix.enable = true;
}
