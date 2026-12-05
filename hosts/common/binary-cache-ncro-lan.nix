{ secrets, ... }:

let
  nix-serve-port = toString secrets.binaryCache.port;
in
{
  services.ncro.settings.upstreams = [
    {
      url = "http://loxez:${nix-serve-port}";
      priority = 50;
      public_key = "loxez-2:KiEo0SMiq3GuZQUunsjAUkhdyHh/YW7gOFqCSqvEcN4=";
    }
    {
      url = "http://tiber:${nix-serve-port}";
      priority = 51;
      public_key = "tiber-2:DMCVLVmsCXa2axNgyt8cjl4+SRl/5rGBer9jLJH4mog=";
    }
  ];
}
