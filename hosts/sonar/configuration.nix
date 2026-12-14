{ config, lib, pkgs, ... }:

let
  sonar_loxez = "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAsHRElc+//1XjBvsQIr5Iv5Niq1yxcVErMW1y/M5j4cBxUmYel/Q7Kemp0IW4rlB/cQBK9jCIHpwAwbOWaW2fEcthd+Http7NCMFAGtmF1UjBUbLvWWTlbjVcRgsHzwvE3OY2FEK/Ovf2sOrHLenAibGUQ41omUBpEMXfKFRyVEH1WHLs0hBcSbU9OucC+yQqlgaEE2Pq/NMkwyuFIZGnPXKvHbBrN/D+/zfA/5xNAoEO8LIwWQeTOQCQhMJC/JSOEN8JrFw+eWjTZ0ZGKCSZLWyhCiL649kEfa2B0749Q20aLcvVN1lvGwT6lOUh9l3Fj3c3qmKFSra4BzFsvf8NxA9lqSi9sRiGbCAezc4QlAJROMqhlaemqMmqaqsVP8i8ScQigDwtdkiKgFOzltrqf8AvSJFl8whzdIMyJvWrG3+3oieZAh688GIKbgWjNKeAyK2IIPFBUFhDcA28pw/YSsevjfKErHD9UkstbrLI6kgSqetOqZw/vVRJLI8rX+4r4NRxMz/7kZX6dREz2GipH2DJHMc/ZI23oFje+cryZa5ck6Se1G+OMlFHntu9Rx+hmZt9L9HZduPLUkil5DewHJnYZ7p/rL0kNEZrnYFOlLAQ3c4TYDtH76vV/FgVNc4dN2RJ1akJVKeS+vv5RMKliaLTHsCLBoLnO9FbXL18w3hYCtq9ussSBDIAyu9QAOzDGe1mcTsLPYnWzCfX0qnYy5E9EWWxMaw7fDWl6yL4/SemGTiprMte+yAE5mP94Xuds6V+kfUgb+jRb+Zm4K3z5nADZjwqxT8Qk78i8AOQMu3SkSD77sQWR0ohy3lTbNbCJhI5waMTfdHNGezV+tGL/iJ7XC3pdGYfWcjfBTedR63nQzqUEGqTrRFTTWX0ALXRbjqHdtM7aUe7JEcvHU5KqRPqeNoiIc6HZPjoHqIkgsVaBEnSoxNYUf9FFdRFUfiGq4sRzZh6uGZKT0JhOkNe6DCHh4QIlXWObr/BoDYDD1RyhWQYp1TnILIt1KnzU7psBzsM5Yq4D1Jy5Kf8vCQPl7B0u5F0v39VqvIoXy5KjEXk9N3kjheSNkpQZrpJz8Q7NMnaQsAU+OaT/vNFNhSDcIxQbAXrunF+pF8ohFFXKZK7B+lNp6ioC6kScKFtOeShZ9rsF7vf1WlOeuYFqaVfiirFs8Q6wx8Tu1eLvm69Hd+yb1T8eLcgx2XvBOdHg3NpjAiK5VXusznNsHjxb5SmPuv7qiiVEInTMgoGHNAs0tdxtJ673yCRj3/cOZKaCUe+RbHcZBuLd9s3aBY0TuEBlNBjZbWGeM3xitKomNnUbhLUC2dQgcTOfBvarOREVkRy+14p61pV8RZPpmwzBUx2vluMZ4b+xgnW8Zq1PnlC9S3iGy2/O+upO/TgQSvEBsYQnvI5w6w9os4drsd6GQsbeThZChQbNbDzdU4FDIN0hp98zewiKS9+mAce3dS4OD+gxZiFuVDRIWaa8dFy7HvjrgiwgVNIraYOKoOq49IsWA7AP2GntMcNNjaQVYHFHoZn64LwY5xzqmlalNkTs3gZUiM9Ww4gDfoa1fMsKxqVChGXH2VpwmohiwvZ+v4k9f6IuIp2kLHaY9DfLL8xCSW1EsD25KiWzkRiWd5JTZWKXiHnMSqBKj/nIXOoBLBDU86OXLRzgvx3sUPjLhKw8HeajQ/KzNsyPDS2sD2iP5shqmVYH5bxBlYjT8jlPjqFExN7ZJE252V91mTerZxLMPS1jw/UXO7MvHlMjIl7FmYYzqoq58hkhjZgNTTybFzcgbTh";
in
{
  imports = [
    ../common/i3wm.nix
    ../common/env-packages.nix
    ../common/env-aliases.nix
    ../common/env-variables.nix
    ../common/nix-experiments.nix
    ../common/fonts.nix
    ../common/neovim.nix
    ../common/keyboards.nix
    ../common/logitech.nix
    ../common/audio.nix
    ../common/bluetooth.nix
    ../common/docker.nix
    ../common/openssh.nix
    ../common/documentation.nix
    ../common/users.nix
    ../common/i18n.nix
    ../common/brave-policies.nix
    ../common/laptops.nix
    ../common/autorandr.nix
    ../common/firefox.nix
    ../common/dconf.nix
    ../common/usb-automounting.nix
    ../common/dolphin-associations-fix.nix
    ../common/binary-cache-pubkeys.nix
    # TODO: Remove once ncro gets merged to nixpkgs
    ../common/binary-cache-ncro.nix

    ../common/secrets-setup.nix

    ../common/wireless-networkmanager.nix
    ../common/main.nix

    ../common/secrets-syncthing.nix

    ./networking.nix

    ./hardware-configuration.nix
  ];

  users.users.sighery.extraGroups = [ "docker" ];
  virtualisation.docker.enableOnBoot = true;

  services.libinput = {
    enable = true;

    touchpad = {
      accelProfile = "flat";
      accelSpeed = "0.55";
    };
  };

  services.tlp = {
    enable = true;
    settings = {
      START_CHARGE_THRESH_BAT0 = 50;
      STOP_CHARGE_THRESH_BAT0 = 75;
    };
  };

  environment.systemPackages = with pkgs; [
    remmina
    dbeaver-bin
  ];

  users.users.sighery.openssh.authorizedKeys.keys = [
    sonar_loxez
  ];

  networking.firewall.enable = false;
}
