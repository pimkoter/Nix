{ inputs, moduleWithSystem, ... }:
{
  flake.nixosModules.tuios = moduleWithSystem (
    { self', ... }: {
      environment.systemPackages = [ self'.packages.tuios ];
    }
  );

  perSystem = { pkgs, ... }: {
    packages = {
      tuios = inputs.wrappers.lib.wrapPackage {
        inherit pkgs;
        package = pkgs.tuios;
      };
    };
  };
}
