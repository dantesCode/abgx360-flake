# abgx360

Xbox 360 ISO verification and auto-fix tool. Verifies and patches stealth data (SS, DMI, PFI) on Xbox 360 disc images.

This packages the **v1.0.7 "Hadzz fork"**, whose online functions point at
[abgx360.hadzz.com](https://abgx360.hadzz.com) (no `abgx360.ini` needed).
Source: `https://abgx360.hadzz.com/dl/abgx360-1.0.7.tar.gz`

## Usage (flakes)

### Run directly

```bash
nix run . -- --help
```

### Add to NixOS flake

```nix
{
  inputs.abgx360.url = "github:you/abgx360-flake";

  outputs = { nixpkgs, abgx360, ... }: {
    nixosConfigurations.yourhost = nixpkgs.lib.nixosSystem {
      modules = [
        ({ pkgs, ... }: {
          environment.systemPackages = [ abgx360.packages.${pkgs.system}.abgx360 ];
        })
      ];
    };
  };
}
```

### Overlay

```nix
{
  nixpkgs.overlays = [ abgx360.overlays.default ];
}
```

Then use `pkgs.abgx360`.

## Usage (non-flakes)

```nix
{ pkgs, ... }:
let
  abgx360 = pkgs.callPackage (builtins.fetchGit {
    url = "https://github.com/dantesCode/abgx360-flake.git";
    rev = "5fc107b2683e3ca600eafb228b882f07b1782780";
  }) { };
in {
  environment.systemPackages = [ abgx360 ];
}
```

## Basic commands

```bash
# Verify an ISO
abgx360 game.iso

# Verify and auto-fix
abgx360 --af3 game.iso

# Check an SS/DMI/PFI file
abgx360 SS.bin DMI.bin PFI.bin
```

## License

Upstream license is unknown / unfree. All credit to Seacrest (original
developer) and Hadzz (v1.0.7 fork and mirror). This flake only provides build
infrastructure.
