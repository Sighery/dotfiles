{ config, lib, pkgs, ... }:

let
  tiber_loxez = "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAnM7ldaUVH1drut2PotRjTnfAud8edkOwnGuwHJWmH/91f7y5zzGwEMQ2kx0R1UtucMybwy740Ftyel15s22jjMQyPYhKV29z1QuM2cwfWW8oIIb2EcrsnK9iIkEwqIoVqReq3qn627PxfeJ8VR5Los1IRuKxBlmrBpHg/pBGuwgla1lYYkwhygtteLn/+qeKRrQMADA0NBKdeD9OB3Kz0Zcdo54hc55/Dd0hQoK0YgcUaCfPfHj5+uBeqlevMoAndFg1wgLk7OlFqGDR22FU7R9XI3HyoEGmrsX+5A+1bFxE/klsfrqdWNRTKZm3CD8lT9xTVbtUNML2K583grHMMurVCfGN6+8es8TNX8YqLtiONSdCIP67u5iD/ZZYsx0Pa8v6Ui0Mu/vv7pJqH2e71hiMqCASH+0hAmwqw2d5CHLoEF9RdEUIp4DL9CMkf7irFcHth0lpmLM58k1fdBhEVhKcvkAxeAlpgh5GF0uQHkFzSxdE7+d2J7kcPbdeUAePJf6xYDc5VYmEo9/ol/HyckL/vUfF0d4Q+Dr8bWUuGrZG/J5hhVyrUXWctKsxiAyN+AmD+7KT45PKvTeHB7GPqxE/RC+PxaP92+S9K032nM/j5/sIpVax4d0fAegoTXAnweuWh1tQfN/Fvp/G09+mDlldLr8SyiVqSbjkJDv++cA+FMQal32aaFZiYcEOBU7WGJMRZBcCG6yUwhQsN/4k82NqKPF2zrhrePt4pW9lfxiWtUpEMZnSbpbpRw+7UYvMEIxaJk1RZg/+8r++tNCQruOMJ/DGltmVbRkNmzWKHZNF5tWzWXxG3kmcYjirsWhh8kNmCdVhV4HJUVUlRYUm0ZN8bp0IhCe1E/5i8qQsb/1JC+RKKMXRowcaku81flgnmTWHkjmvtpvUM6X8P5sVG6HEBUMiCcVZ+WI+GW5QlcmzVRACgrHR52GkhvhwDSOwHTUks5nUuPkgFBRb9Dhe/ffPk+1/K45N3Jqvea4id4FSg02N8erELZR3HtNTCh8TVqk7t+h0kAztqYn2hkBxsav4M68fkV7InKdue50QBjQeErCxe4L5SYuyg64VfAU+1J+hpnCnxwlNc+itMXM2EBGv3WbIntOYkQnPp81cEBET62+GBMzv+qvV1f9EY7/zkioX71gp/bhVVz+72X0zNUb+ZtRhr2ZwvW/EyiGA7B1kjbiT+3APgnKyY6EpQX/4Oqy54yF+fpciFO9RePkH4vGehGkUlTNcF4s66vjfekSTZ2zfU8xadMfjFlMCdoaWOluZMSrbWMG4zUuWxCGyTSYJ28XzuMe55UHThIIau2vfSFn2MbmmXrSgg87T3BWLvdAHK4yDHHbJISkDQQ40bDXqfMI+hnvgFDTdVgVEqUzVCT3y6eM5n31LBE1ymKoy7KN7/FRodFQpTn7SApukYdhkDz1VDXH6dHa80m8HobabyXpD2pg3XStCyFSQ3md4K9P0ZhwGIiB+Mhss7w9heX/SQmdNjJvcsUPRf33KX4zB6gCVeUW2RLd3NizSIB6MOw1fU7nym0fo7DwbVxVyXz0QYiLC1v0XcmyJ/ABRb2KNU6xlg0cXqlJeqTtTC4I/q/iGDgctmKDfbFl0U6p3sBpjT6tw52CZhBTnfvPw91ZKAPLbkhBM5mqgSgCk68cVXFWBNTpLeeVDTh5ehw+net4fjumoqUAiv+rTmMHNcnxgiQ7vYRWLA41kEKjx7eJgBGswHD3Rj/uuriqQnXEQ7QWlIZaLZ6RQnI0laKX3BBEVw6FeJLtkfrD3ORV6Ab1z";
in
{
  imports = [
    ../common/i3wm.nix
    ../common/env-packages.nix
    ../common/env-packages-personal.nix
    ../common/env-aliases.nix
    ../common/env-variables.nix
    ../common/nix-experiments.nix
    ../common/fonts.nix
    ../common/neovim.nix
    ../common/logitech.nix
    ../common/audio.nix
    ../common/bluetooth.nix
    ../common/docker.nix
    ../common/openssh.nix
    ../common/mdns.nix
    ../common/documentation.nix
    ../common/users.nix
    ../common/i18n.nix
    ../common/brave-policies.nix
    ../common/arandr.nix
    ../common/laptops.nix
    ../common/firefox.nix
    ../common/dconf.nix
    ../common/usb-automounting.nix
    ../common/dolphin-associations-fix.nix
    ../common/binary-cache-pubkeys.nix
    ../common/binary-cache-ncro.nix
    ../common/binary-cache-ncro-lan.nix

    ../common/wireless.nix
    ../common/main.nix

    ../common/secrets-setup.nix
    ../common/secrets-syncthing.nix

    ../common/binary-cache-sign.nix
    ../common/binary-cache-serve.nix

    ./hardware-configuration.nix
  ];

  services.tlp = {
    enable = true;
    settings = {
      START_CHARGE_THRESH_BAT0 = 50;
      STOP_CHARGE_THRESH_BAT0 = 75;
    };
  };

  users.users.sighery.packages = with pkgs; [
    discord
    kdePackages.kate
    spotify
    wpa_supplicant_gui
  ];

  users.users.sighery.openssh.authorizedKeys.keys = [
    tiber_loxez
  ];

  networking.firewall.enable = false;
}
