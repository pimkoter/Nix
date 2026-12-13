{
  perSystem = { pkgs, lib, ... }: {
    packages.auth-gh = pkgs.writeShellApplication {
      name = "auth-gh";
      text = ''
        NIX_CONFIG="access-tokens = github.com=$(${lib.getExe pkgs.gh} auth token)"
        export NIX_CONFIG
        echo "$NIX_CONFIG"
      '';
    };
  };
}
