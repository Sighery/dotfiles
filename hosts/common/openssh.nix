{ lib, ... }:

{
  services.openssh = {
    enable = true;

    generateHostKeys = true;
    enableRecommendedAlgorithms = true;

    hostKeys = [
      {
        type = "rsa";
        bits = 4096;
        path = "/etc/ssh/ssh_host_rsa_key";
      }
      {
        type = "ecdsa";
        bits = 384;
        path = "/etc/ssh/ssh_host_ecdsa_key";
      }
      {
        type = "mldsa44-ed25519";
        bits = 4096;
        path = "/etc/ssh/ssh_host_mldsa44_ed25519_key";
      }
    ];

    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";

      # TODO: Remove once Nixpkgs gets rid of curve25519 KEX
      KexAlgorithms = lib.mkForce [
        "mlkem768x25519-sha256"
        "sntrup761x25519-sha512"
        "sntrup761x25519-sha512@openssh.com"
      ];
    };
  };
}
