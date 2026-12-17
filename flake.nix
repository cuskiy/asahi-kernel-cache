{
  description = "Standalone linux-asahi kernel build, for caching via Cachix";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";

    apple-silicon-support = {
      url = "github:nix-community/nixos-apple-silicon";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, apple-silicon-support }:
    let
      system = "aarch64-linux";

      pkgs = import nixpkgs {
        inherit system;
        overlays = [
          apple-silicon-support.overlays.default
        ];
      };
    in
    {
      packages.${system} = {
        linux-asahi = pkgs.linux-asahi.kernel;
        linux-asahi-modules = pkgs.linux-asahi.kernel.modules;
        linux-asahi-dev = pkgs.linux-asahi.kernel.dev;
        uboot-asahi = pkgs.uboot-asahi;
      };
    };
}
