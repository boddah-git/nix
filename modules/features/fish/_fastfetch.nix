{ pkgs, ... }:
{
  programs.fastfetch.enable = true;
  programs.fastfetch.settings = {
    logo = {
      type = "file";
      source = "~/nix/icon";
      color = {
        "1" = "#4d6fb7";
        "2" = "#77b6e1";
      };
      padding = {
        top = 1;
        left = 2;
      };
    };

    modules = [
      "title"
      "separator"
      "os"
      "host"
      "kernel"
      "uptime"
      "packages"
      "shell"
      "display"
      "de"
      "wm"
      "wmtheme"
      "theme"
      "icons"
      "font"
      "cursor"
      "terminal"
      "terminalfont"
      "cpu"
      "gpu"
      "memory"
      "swap"
      "disk"
      "localip"
      "battery"
      "poweradapter"
      "locale"
      "break"
      "colors"
    ];

  };

}
