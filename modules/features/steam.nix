{ moduleWithSystem, ... }:
{
  flake.nixosModules.steam = moduleWithSystem (
    { unfreePkgs, ... }: {
      programs.steam = {
        enable = true;
        package = unfreePkgs.steam;
        remotePlay.openFirewall = true;
        dedicatedServer.openFirewall = true;
      };
    }
  );
}
