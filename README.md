# abgx360

Xbox 360 ISO verification and auto-fix tool. Verifies and patches stealth data (SS, DMI, PFI) on Xbox 360 disc images.

Upstream: [vin047/abgx360](https://github.com/vin047/abgx360) (Linux/BSD port)

## Usage (flakes)

### Run directly

```bash
nix run github:dantesCode/abgx360-flake -- --help
```

### Add to NixOS flake

```nix
{
  inputs.abgx360.url = "github:dantesCode/abgx360-flake";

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
  } + "/default.nix") { };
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

Upstream license is unknown / unfree. The abgx360.cc website is defunct. This
flake only provides build infrastructure.
