{ inputs, ... }:
{
  flake.homeModules.luciole = {
    imports = [ inputs.luciole.homeModules.default ];

    programs.luciole = {
      enable = true;
      settings = {
        schema_version = 1;
        # add keys here; see https://docs.noctalia.dev/luciole/configuration/
      };
    };

    # Installing Luciole doesn't make it the default file manager.
    xdg.mimeApps = {
      enable = true;
      defaultApplications."inode/directory" = "dev.noctalia.luciole.desktop";
    };
  };
}
