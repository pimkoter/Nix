{
  perSystem = { inputs', pkgs, ... }: {
    packages.neovim =
      if builtins.pathExists ./neopim/flake.nix then
        (builtins.getFlake (toString ./neopim)).packages.${pkgs.system}.default
      else
        inputs'.neovim.packages.default;
  };
}
