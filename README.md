# nix

NixOS (Lix) + Home Manager + niri/Noctalia, built with
[flake-parts](https://flake.parts) and [import-tree](https://github.com/vic/import-tree)
(every non-`_` file under `modules/` is a flake-parts module).

## Layout

- `modules/hosts/<host>/` – NixOS configuration, hardware, Home Manager entry point
- `modules/features/<name>/` – one feature per directory, exposing `nixosModules.*`,
  `homeModules.*` and/or wrapped `packages.*`; `_*.nix` files are private fragments
- `modules/_lib/constants.nix` – shared values (apps, keyboard, fonts)
- `modules/dev.nix` – formatter, devShell, checks

## Commands

```sh
sudo nixos-rebuild switch --flake .#desktop
home-manager switch --flake .#boddah@desktop   # standalone, non-NixOS
nix fmt
nix flake check
nix flake update
```
