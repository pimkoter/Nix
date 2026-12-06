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
          just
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
        ];
    }
  );
}
