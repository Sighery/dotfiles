{
  description = "NixOS Configuration flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";
    nixpkgs-unstable.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    ncro = {
      url = "github:manic-systems/ncro";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    vsc-go-away-llms = {
      url = "github:rpavlik/vsc-go-away-llms";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    secrets.url = "github:Sighery/dotfiles-secrets";
  };

  outputs = { self, nixpkgs, ... }:
    let
      forAllSystems =
        import ./lib/for-all-systems.nix { inherit (nixpkgs) lib; };

      packagesOverlay = final: prev:
        import ./pkgs final;

      overrides = import ./overrides { inherit (nixpkgs) lib; };

      overlay = nixpkgs.lib.composeManyExtensions [
        packagesOverlay
        overrides
      ];

      packagesFor = system:
        let
          pkgs = import nixpkgs {
            inherit system;
            overlays = [ overlay ];
          };
        in
        import ./pkgs pkgs;
    in
    {
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixpkgs-fmt;

      nixosModules = import ./modules;
      packages = forAllSystems nixpkgs.lib.systems.flakeExposed packagesFor;
      overlays.default = overlay;

      nixosConfigurations = import ./nixos-systems.nix {
        inherit self forAllSystems;
      };
    };
}
