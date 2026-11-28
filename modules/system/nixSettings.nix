{ inputs, ... }:
{
  flake.nixosModules.nixSettings = { config, ... }: {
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
          b00 = "#1e1e2e";
          b01 = "#181825";
          b02 = "#313244";
          b03 = "#45475a";
          b04 = "#585b70";
          b05 = "#cdd6f4";
          b06 = "#f5e0dc";
          b07 = "#b4befe";
          b08 = "#f38ba8";
          b09 = "#fab387";
          b0A = "#f9e2af";
          b0B = "#a6e3a1";
          b0C = "#94e2d5";
          b0D = "#89b4fa";
          b0E = "#cba6f7";
          b0F = "#f2cdcd";
        };
      };
    };
}
