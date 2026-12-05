{ config, secrets, ... }:

let
  hostname = config.networking.hostName;
in
{
  systemd.tmpfiles.rules = [
    "d /var/lib/sops-nix 1700 root root - -"
    "e /var/lib/sops-nix 1700 root root - -"
    "z /var/lib/sops-nix/host_key 0600 root root - -"
  ];

  sops.defaultSopsFile = "${secrets}/secrets/${hostname}/main.yaml";
  sops.age.keyFile = "/var/lib/sops-nix/host_key";
  sops.age.generateKey = false;
  sops.age.sshKeyPaths = [ ];
  sops.gnupg.sshKeyPaths = [ ];
}
