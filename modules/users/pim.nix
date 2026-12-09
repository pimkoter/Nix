{ moduleWithSystem, ... }:
{
  flake.nixosModules.pim = moduleWithSystem (
    {
      inputs',
      self',
      pkgs,
      unfreePkgs,
      ...
    }:
    {
      config,
      ...
    }:
    {
      users.users.pim = {
        isNormalUser = true;
        hashedPasswordFile = config.sops.secrets."passwords/pim".path;
        shell = self'.packages.bash;
        extraGroups = [
          "root"
          "wheel"
          "input"
          "uinput"
        ];
      };

      sops.secrets = {
        "passwords/pim".neededForUsers = true;
        "keys/pim-private" = {
          path = "/home/pim/.ssh/id_ed25519";
          owner = "pim";
          group = "users";
          mode = "0600";
        };
        "keys/pim-public" = {
          path = "/home/pim/.ssh/id_ed25519.pub";
          owner = "pim";
          group = "users";
          mode = "0600";
        };
      };

      environment.systemPackages =
        with pkgs;
        [
          # Browsers / Desktop applications
          blender
          evince
          kicad
          libreoffice
          orca-slicer
          poppler-utils
          qbittorrent
          thunderbird
          inputs'.zennotes.packages.default

          # CLI utilities
          bottom
          fd
          ffmpeg
          fzf
          jq
          ripgrep
          sops
          tack
          tesseract
          unzip
          wl-clipboard-rs
          zoxide

          # Communication
          vesktop

          # Development
          better-adb-sync
          compose2nix
          devenv
          sdkmanager
          verible

          # Gaming
          heroic
          prismlauncher
          satisfactorymodmanager

          # Networking
          dig
          nmap
          wifi-qr
        ]
        ++ [
          unfreePkgs.ltspice
          unfreePkgs.steam-run
          unfreePkgs.android-tools
          self'.packages.git
          self'.packages.freecad
          self'.packages.qutebrowser
          self'.packages.niks
        ];
    }
  );
}
