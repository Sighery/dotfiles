{ ... }:

{
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    nssmdns6 = true;
    settings = {
      publish.disable-publishing = false;
      publish.publish-addresses = true;
      publish.publish-workstation = true;
    };
  };
}
