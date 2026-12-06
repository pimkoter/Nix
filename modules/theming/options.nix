{ lib, ... }:
{
  perSystem = {
    options = {
      theme = {
        name = lib.mkOption {
          type = lib.types.str;
          default = "catppuccin";
          description = "The global color theme.";
        };

        flavor = lib.mkOption {
          type = lib.types.str;
          default = "mocha";
          description = "The theme flavor.";
        };

        colors = {
          b00 = lib.mkOption {
            type = lib.types.str;
            default = "#1e1e2e";
          };

          b01 = lib.mkOption {
            type = lib.types.str;
            default = "#181825";
          };
          b02 = lib.mkOption {
            type = lib.types.str;
            default = "#313244";
          };
          b03 = lib.mkOption {
            type = lib.types.str;
            default = "#45475a";
          };
          b04 = lib.mkOption {
            type = lib.types.str;
            default = "#585b70";
          };
          b05 = lib.mkOption {
            type = lib.types.str;
            default = "#cdd6f4";
          };
          b06 = lib.mkOption {
            type = lib.types.str;
            default = "#f5e0dc";
          };

          b07 = lib.mkOption {
            type = lib.types.str;
            default = "#b4befe";
          };

          b08 = lib.mkOption {
            type = lib.types.str;
            default = "#f38ba8";
          };

          b09 = lib.mkOption {
            type = lib.types.str;
            default = "#fab387";
          };

          b0A = lib.mkOption {
            type = lib.types.str;
            default = "#f9e2af";
          };

          b0B = lib.mkOption {
            type = lib.types.str;
            default = "#a6e3a1";
          };

          b0C = lib.mkOption {
            type = lib.types.str;
            default = "#94e2d5";
          };

          b0D = lib.mkOption {
            type = lib.types.str;
            default = "#89b4fa";
          };

          b0E = lib.mkOption {
            type = lib.types.str;
            default = "#cba6f7";
          };

          b0F = lib.mkOption {
            type = lib.types.str;
            default = "#f2cdcd";
          };
        };
      };
    };
  };
}
