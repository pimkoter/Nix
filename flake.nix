{
  description = "Config";

  # No `inputs` here: pins live in .tack/pins.toml and are locked in
  # .tack/pins.lock.json. Update with `tack update` instead of `nix flake update`.

  outputs =
    { self, ... }:
    let
      tackInputs = import ./.tack;
      # flake-parts expects `inputs.self`, which a tack resolver doesn't provide.
      inputs = tackInputs // {
        self = self // {
          inherit inputs;
        };
      };
    in
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [ (inputs.import-tree ./modules) ];
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
    };
}
