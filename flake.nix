{
  description = "abgx360 v1.0.7 (Hadzz fork) - Xbox 360 ISO verification and auto-fix tool";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
  let
    systems = [ "x86_64-linux" "aarch64-linux" ];
    forAllSystems = nixpkgs.lib.genAttrs systems;
  in {
    packages = forAllSystems (system: {
      abgx360 = nixpkgs.legacyPackages.${system}.callPackage ./default.nix { };
      default = nixpkgs.legacyPackages.${system}.callPackage ./default.nix { };
    });

    overlays.default = final: prev: {
      abgx360 = final.callPackage ./default.nix { };
    };
  };
}
