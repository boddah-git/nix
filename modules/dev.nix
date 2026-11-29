{ self, ... }:
{
  perSystem =
    { pkgs, system, ... }:
    {
      formatter = pkgs.nixfmt;

      devShells.default = pkgs.mkShell {
        packages = with pkgs; [
          nixfmt
          nixd
          statix
          deadnix
        ];
      };

      # `nix flake check` builds the system, so a broken update is caught early.
      checks = pkgs.lib.optionalAttrs (system == "x86_64-linux") {
        desktop = self.nixosConfigurations.desktop.config.system.build.toplevel;
      };
    };
}
