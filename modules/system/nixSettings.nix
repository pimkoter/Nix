{ inputs, ... }:
{
  flake.nixosModules.nixSettings = {
    system.stateVersion = "26.11";
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  perSystem =
    {
      system,
      lib,
      config,
      ...
    }:
    let
      unFree = {
        allowUnfreePredicate =
          pkg:
          builtins.elem (lib.getName pkg) [
            "spotify"
            "steam"
            "ltspice"
            "android-sdk-platform-tools"
            "steam-unwrapped"
            "libnvvm"
            "open-webui"
            "cuda_cccl"
            "cuda_nvrtc"
            "cccl"
            "libcublas"
            "cuda_crt"
            "cuda_nvcc"
            "cuda_cudart"
            "nvidia-settings"
            "nvidia-x11"
          ];
      };
    in
    {
      _module.args = {
        pkgs = import inputs.nixpkgs {
          inherit system;
        };

        stablePkgs = import inputs.nixpkgsStable {
          inherit system;
        };

        unfreePkgs = import inputs.nixpkgs {
          inherit system;
          config.allowUnfreePredicate = unFree.allowUnfreePredicate;
        };

        stableUnfreePkgs = import inputs.nixpkgsStable {
          inherit system;
          config.allowUnfreePredicate = unFree.allowUnfreePredicate;
        };

        colorPalette = {
          b00 = config.theme.colors.b00;
          b01 = config.theme.colors.b01;
          b02 = config.theme.colors.b02;
          b03 = config.theme.colors.b03;
          b04 = config.theme.colors.b04;
          b05 = config.theme.colors.b05;
          b06 = config.theme.colors.b06;
          b07 = config.theme.colors.b07;
          b08 = config.theme.colors.b08;
          b09 = config.theme.colors.b09;
          b0A = config.theme.colors.b0A;
          b0B = config.theme.colors.b0B;
          b0C = config.theme.colors.b0C;
          b0D = config.theme.colors.b0D;
          b0E = config.theme.colors.b0E;
          b0F = config.theme.colors.b0F;
        };
      };
    };
}
