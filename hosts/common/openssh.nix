{ lib, ... }:

{
  services.openssh = {
    enable = true;

    generateHostKeys = true;
    enableRecommendedAlgorithms = true;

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
