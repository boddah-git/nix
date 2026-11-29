{ lib, ... }:

{
  programs.fish = {
    shellAliases = {
      ll = "eza -l";
      g = "git";
      ls = "eza";
      cat = "bat";
      find = "fd";
      grep = "rg";
      nixup = "nix flake update nixpkgs --flake ~/nix";
      nixswitch = "nh os switch ~/nix -H desktop";
      nixgc = "nix-collect-garbage -d";
    };

    shellAbbrs = {
      gc = "git commit";
      nixtry = "nix-shell -p";
    };
  };
}
