{ ... }: {

  flake.homeModules.kitty = { ... }: {
    imports = [
      ./_appearance.nix
      ./_behavior.nix
      ./_includes.nix
    ];

    programs.kitty.enable = true;
  };

}
