{ self, inputs, ... }:
{
  imports = [ inputs.treefmt-nix.flakeModule ];

  # Exposes `debug`, `currentSystem`, ... outputs so nixd can read this flake's
  # option declarations (see modules/features/nvim/_languages/nix.nix).
  debug = true;

  perSystem =
    {
      pkgs,
      system,
      self',
      ...
    }:
    {
      # Provides `nix fmt` and `checks.<system>.treefmt`.
      treefmt = {
        projectRootFile = "flake.nix";
        programs.nixfmt.enable = true;
      };

      devShells.default = pkgs.mkShell {
        packages = with pkgs; [
          nixfmt
          nixd
          statix
          deadnix
        ];
      };

      checks = {
        # Runs `niri validate` on the generated KDL (done by the wrapper at build time).
        niri = self'.packages.niri;
      }
      // pkgs.lib.optionalAttrs (system == "x86_64-linux") {
        # `nix flake check` builds the whole system, so a broken update is caught early.
        desktop = self.nixosConfigurations.desktop.config.system.build.toplevel;
      };
    };
}
