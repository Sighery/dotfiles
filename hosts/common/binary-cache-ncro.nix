{ ... }:

let
  ncro-port = "8089";
in
{
  services.ncro = {
    enable = true;

    settings = {
      server.listen = ":${ncro-port}";
      logging.timestamps = false;

      upstreams = [
        {
          url = "https://cache.nixos.org";
          priority = 10;
          public_key = "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=";
        }
      ];
    };
  };

  nix.settings.substituters = [ "http://localhost:${ncro-port}" ];
}
