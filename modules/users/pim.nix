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

      environment.systemPackages = with pkgs; [
        # Desktop applications
        blender
        self'.packages.freecad
        evince
        kicad
        libreoffice
        unfreePkgs.ltspice
        orca-slicer
        poppler-utils
        qbittorrent
        self'.packages.qutebrowser
        thunderbird
        inputs'.zennotes.packages.default

        # CLI utilities
        bottom
        fd
        ffmpeg
        fzf
        self'.packages.git
        jq
        ripgrep
        self'.packages.niks
        sops
        tack
        tesseract
        unzip
        wl-clipboard-rs
        zoxide

        # Communication
        vesktop

        # Development
        unfreePkgs.android-tools
        better-adb-sync
        compose2nix
        devenv
        self'.packages.neovim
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
      ];
    }
  );
}
