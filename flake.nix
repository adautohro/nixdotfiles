{
  description = "my NixOS Flake";

  inputs = { };

  outputs =
    inputs:
    let
      tackPins = import ./.tack { };
      allInputs = inputs // tackPins;
    in
    tackPins.flake-parts.lib.mkFlake { inputs = allInputs; } (tackPins.import-tree ./modules);
}
