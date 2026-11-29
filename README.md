# nix

NixOS (Lix) + Home Manager + niri/Noctalia, built with
[flake-parts](https://flake.parts) and [import-tree](https://github.com/vic/import-tree)
(every non-`_` file under `modules/` is a flake-parts module).

## Layout

- `modules/hosts/<host>/` – NixOS configuration, hardware, Home Manager entry point
- `modules/features/<name>/` – one feature per directory, exposing `nixosModules.*`,
  `homeModules.*` and/or wrapped `packages.*`; `_*.nix` files are private fragments
- `modules/_lib/constants.nix` – shared values (apps, keyboard, fonts)
- `modules/dev.nix` – treefmt, devShell, checks, flake-parts `debug` (for nixd)

With direnv installed, `direnv allow` loads the devShell (nixd, statix, deadnix).

## Commands

```sh
nh os switch .                                  # or: sudo nixos-rebuild switch --flake .#desktop
home-manager switch --flake .#boddah@desktop   # standalone, non-NixOS
nix fmt                                         # treefmt (nixfmt)
nix build .#niri                                # builds + runs `niri validate` on the config
nix flake check                                 # formatting, niri validation, full system build
nix flake update
```
