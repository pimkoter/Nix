{ moduleWithSystem, ... }:
{
  flake.nixosModules.bianca = moduleWithSystem (
    {
      pkgs,
      ...
    }:
    {
      config,
      ...
    }:
    {
      users.users.bianca = {
        isNormalUser = true;
        hashedPasswordFile = config.sops.secrets."passwords/bianca".path;
      };

      sops.secrets."passwords/bianca".neededForUsers = true;

      environment.systemPackages = with pkgs; [
        # Browsers / Desktop applications
        evince
        libreoffice
        thunderbird

        # CLI utilities
        ffmpeg
        unzip
        wl-clipboard-rs
      ];
    }
  );
}
