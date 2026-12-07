{ inputs, ... }: {
  flake.nixosModules.sops = {
    imports = [ inputs.sops-nix.nixosModules.sops ];

    sops = {
      defaultSopsFile = ./secrets.yaml;
      defaultSopsFormat = "yaml";
      age = {
        sshKeyPaths = [
          "/etc/ssh/ssh_host_ed25519_key"
        ];
        keyFile = "/var/lib/sops-nix/key.txt";
        generateKey = true;
      };
    };

    # Allow the users group to read the host key for secret decryption
    systemd.tmpfiles.rules = [
      "z /etc/ssh/ssh_host_ed25519_key 0640 root users - -"
      "z /preserve/etc/ssh/ssh_host_ed25519_key 0640 root users - -"
    ];

    users.groups.sops = { };
  };
}
