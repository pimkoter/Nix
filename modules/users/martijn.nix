{ moduleWithSystem, ... }:
{
  flake.nixosModules.martijn = moduleWithSystem (
    {
      pkgs,
      ...
    }:
    {
      config,
      ...
    }:
    {
      users.users.martijn = {
        isNormalUser = true;
        hashedPasswordFile = config.sops.secrets."passwords/martijn".path;
      };

      sops.secrets."passwords/martijn".neededForUsers = true;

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
