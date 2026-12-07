{ inputs, self, ... }: {
  flake.nixosConfigurations.Boomur = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      # System configuration
      {
        nixpkgs.hostPlatform = "x86_64-linux";
        networking.hostName = "Boomur";
      }

      nixSettings
      sysSettings
      sysPkgs

      # Boot and storage
      boot

      # Hardware
      { imports = [ ./_hardware-configuration.nix ]; }
      nvidia

      # Networking
      networking

      # Desktop environment
      kde
      ly
      kitty

      # System services and security
      services
      sops
      herdr

      # Shell and terminal
      bash
      oh-my-posh

      # CLI utilities
      atuin
      bat
      eza
      fastfetch
      git

      # Applications
      neovim
      spicetify
      steam

      # Users
      root
      pim
      bianca
      martijn
    ];
  };
}
