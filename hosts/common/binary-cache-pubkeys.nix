{ secrets, ... }:

{
  nix.settings.trusted-public-keys = [
    "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
    "loxez-2:KiEo0SMiq3GuZQUunsjAUkhdyHh/YW7gOFqCSqvEcN4="
    "tiber-2:DMCVLVmsCXa2axNgyt8cjl4+SRl/5rGBer9jLJH4mog="
  ];
}
