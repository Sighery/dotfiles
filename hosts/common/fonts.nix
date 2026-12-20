{ pkgs, ... }:

{
  fonts = {
    enableDefaultPackages = true;
    fontDir.enable = true;

    packages = with pkgs; [
      fantasque-sans-mono
    ];

    fontconfig.enable = true;
    fontconfig.defaultFonts.monospace = [ "Fantasque Sans Mono" ];
  };
}
