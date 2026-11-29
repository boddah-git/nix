{ ... }: {
  flake.homeModules.fish = { pkgs, ... }: {
    imports = [
      ./_aliases.nix
      ./_behavior.nix
      ./_plugins/tide.nix
      ./_fastfetch.nix
      # ./_prompt.nix
    ];

    # Base configuration for fish
    programs.fish.enable = true;

    home.packages = with pkgs; [
      eza
      bat
      fd
      ripgrep
      tree
      wl-clipboard
      btop
      gh
      lazygit
    ];
  };
}
