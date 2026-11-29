{ pkgs, ... }:
{
  vim.clipboard = {
    enable = true;
    providers = {
      wl-copy.enable = pkgs.stdenv.hostPlatform.isLinux;
    };
    registers = "unnamedplus";
  };
}
