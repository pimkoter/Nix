{ inputs, moduleWithSystem, ... }: {
  flake.nixosModules.lazygit = moduleWithSystem (
    { self', ... }: {
      environment = {
        systemPackages = [ self'.packages.lazygit ];
      };
    }
  );
  perSystem =
    {
      self',
      pkgs,
      lib,
      ...
    }:
    {
      packages = {
        lazygit = inputs.wrappers.lib.wrapPackage {
          inherit pkgs;
          package = pkgs.lazygit;
          env = {
            EDITOR = lib.getExe self'.packages.neovim;
          };
        };
      };
    };
}
