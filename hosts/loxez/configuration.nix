{ config, lib, pkgs, ... }:

let
  loxez_tiber = "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAXL7qG/cp5YoQggtqJovr3uGsbuWXVCfBiFJCPMp7XsD48WpeJChbbmrETfSBVBFIlDjTENyiF4S/h7f70Q9p1l+9SAR+HSiIZIo8uwKOTnReGLzwjuHalVcBLm+Bt+PHz0vlGfgQTqlj7XdjeAoWckM8+hKy20zR+2IzkJ0LI31WHut4v7E02V2GvFeBdUEox+0qRLkiGt1HLb76m19wDi3AlAvTxBYAYG3qEzYevaZrlSAFZSK48YMCKN8y4OqWNc+w18nXRoOmdlJRz8cJtIJbmfkB6fi974As0mwwm5C847OQnCyDLNMI2zjLfQ2EcNDCj8Uv3oA2L9QaKWV4YvEYh37NzJK62vfKq12nWU+StMoy4/xAfEqDjMXm4Ocm9dpcG0wrlqW150OejQhWwwH8deKuW4Tz0SG8ysN0r3AqyzhpKPudTbfE1O5o5l7T/REj7jpXZdpDY+MZXCZOJ0GXCg9HcSDL2+mwH++iShucaAMSCR85HWoeExN4UWmRWsYrJbUH+gBINqhF8mdqcfelZ+zWVzKx4ll8RBWr/bkJoAIs+9MG087Ic8jeuVqId4WOifIpabYmJFlJJzq/t0VL7th3CbOxvYYrmbJBzp8GwvqVHAkDBcYOmeyrpRwWv8mvfclDDhdR7Xil7hHXDupMZvT8OywaODixfsUN/Uhkr2u/uAZSa9YSNGLji65eNPjHm3Sso4Gp/kgehRl7dbleR8eWz44mOIU8T72s3RkQm4Kt4g65VK3rdcV9GRcRANKOmeR0NqAynYLV4TnJdVZ8I9Ku39JxxDBkTqBXev/3nHH3YCVZI7jBwyp2MLtoWiXB7tZbV7ec0siQColoohYrzLxlmE+/HgAt33KkWZ80H9nELim/pBfAqFZtCSVi6tztfYzWgriRxGGBYffHyQAdkAqNCfWQ68FfH+P7dwxIHwZlNHsapDA04JoCJ4Ur6G6D9sLK9GcDaoSZmHB3bDEj7z5v9XwiWRheHFd4OTvsCZW82NTeJ1At2P3JwfLXEReAw4DFUus+s2xQ9JtPUOBU7gBUC/KHDTI5BSxAIQEftfPCoi7vSnBiY9ldKw/VBZjxLkXbb8ahBZeRcEPtAIZpuTCGJ+XM8Ag9J4RFY6m3AglAkGarBNv6GibL8eDD0yzTHaSPakGxKNz8s2WUZ58Nx6zO5iC4p7P6Gy08HVKJ/pNo+QnTGz+40lFo0xX2rS//98P/3uJY+LfU+HCu6rrjgwrUWfo1+835CSFkUW7KT4sDxwaSBDDogD8obkTC5xpic9UnLFDclgOyDfXMG0Bt6rDYX5avHyjEaZciJg9z/mee2P2yyBxko0WKqqMSuRc42llkZ+ibTUoqOBptJWx0pUAPXoMURPxwfOdGaAzgtmDRgnnsALKrvRXLiZT+tA2mFaTQqX9j22a0IOapjA7Mh2OlYegZCkBV3sPhpDbd3fRRQV8xH/W0BuIe5pLwkuRBjCREgRd/JJsSyBVjQaWs8rn35IVhWUcjT0fF0S55SMaTDN9r66YuPfyyuPd7rDqTFQNldHkGwneLigtnRI6jDAK/HR+3JEmZL34nLIlzdiqix6iXyiZgVB9ByS0j6T4dbkuDxb2ftDgVQNHPZ0HKGTQngg3r7OOHclW9DnoC9gMqI4GcZogjkNOBqwLVK1422lRFbnoeK9QWjOeJw0EakRJE4N3qXw6hHR+EFR1mgscZYSK6rQ3vyanmm7ZGUpq2eOeIrNhSUYTKyWnUfPYXJr1w+jCcFOh50PNANYDvK/N84u4c1E5b5d/T895Q";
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
    ../common/firefox.nix
    ../common/dconf.nix
    ../common/usb-automounting.nix
    ../common/dolphin-associations-fix.nix
    ../common/kindles-networking.nix
    ../common/ghidra.nix
    ../common/binary-cache-pubkeys.nix
    ../common/binary-cache-ncro.nix
    ../common/binary-cache-ncro-lan.nix

    ../common/main.nix

    ../common/secrets-setup.nix
    ../common/secrets-syncthing.nix

    ../common/binary-cache-sign.nix
    ../common/binary-cache-serve.nix

    ./networking.nix
    ./hardware-configuration.nix
  ];

  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    pkgsCross.armv7l-hf-multiplatform.glibc
  ];

  boot.binfmt.emulatedSystems = [
    "aarch64-linux"
    "armv7l-linux"
    "armv6l-linux"
  ];

  services.xserver.videoDrivers = [ "nvidia" ];

  users.users.sighery.packages = with pkgs; [
    darktable
    discord
    droidcam
    kdePackages.kate
    ns-usbloader
    nsz
    spotify
  ];

  environment.systemPackages = with pkgs; [
    picard
    audacity
    davinci-resolve-studio
    qbittorrent
    android-tools
  ];

  services.udev.extraRules = ''
    SUBSYSTEM=="usb", ATTRS{idVendor}=="057e", ATTRS{idProduct}=="3000", MODE="0666"
  '';

  services.plex = {
    enable = true;
    openFirewall = true;
  };

  users.users.sighery.openssh.authorizedKeys.keys = [
    loxez_tiber
  ];

  networking.firewall.enable = false;
}
