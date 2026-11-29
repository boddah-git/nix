{ self, inputs, ... }:
let
  constants = import ../../_lib/constants.nix { };
in
{
  flake.nixosModules.desktopConfiguration =
    { pkgs, ... }:
    {
      imports = [
        self.nixosModules.desktopHardware
        self.nixosModules.fonts
        self.nixosModules.niri
        self.nixosModules.homeManager
        inputs.nix-index-database.nixosModules.nix-index
      ];

      # Lix: use its package set for tools that link against the Nix libraries.
      nixpkgs.overlays = [
        (final: prev: {
          inherit (prev.lixPackageSets.stable)
            nixpkgs-review
            nix-eval-jobs
            nix-fast-build
            colmena
            ;
        })
      ];
      nixpkgs.config.allowUnfree = true;

      nix = {
        package = pkgs.lixPackageSets.stable.lix;
        settings = {
          experimental-features = [
            "nix-command"
            "flakes"
          ];
          trusted-users = [
            "root"
            "boddah"
          ];
          # extra-* keeps cache.nixos.org and its key as defaults.
          extra-substituters = [ "https://noctalia.cachix.org" ];
          extra-trusted-public-keys = [
            "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
          ];
        };
        optimise.automatic = true;
      };

      # nh: nicer rebuilds (`nh os switch .`) and garbage collection.
      # programs.nh.clean replaces nix.gc (the two are mutually exclusive).
      programs.nh = {
        enable = true;
        # flake = "/home/boddah/nix";  # set to your checkout to run `nh os switch` anywhere
        clean = {
          enable = true;
          extraArgs = "--keep-since 14d --keep 5";
        };
      };

      # direnv + nix-direnv: loads the devShell (nixd, statix, ...) per project.
      programs.direnv = {
        enable = true;
        nix-direnv.enable = true;
      };

      # Prebuilt nix-index database: `nix-locate`, and `comma` (`, cowsay`).
      programs.command-not-found.enable = false;
      programs.nix-index-database.comma.enable = true;

      home-manager.users.boddah = self.homeModules.desktop;
      home-manager.backupFileExtension = "hm-backup";

      # Boot
      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;
      boot.kernelPackages = pkgs.linuxPackages_latest;

      # Networking
      networking.hostName = "nixos";
      networking.networkmanager.enable = true;

      # Locale
      time.timeZone = "America/Argentina/Buenos_Aires";
      i18n.defaultLocale = "en_US.UTF-8";
      i18n.extraLocaleSettings = {
        LC_ADDRESS = "en_US.UTF-8";
        LC_IDENTIFICATION = "en_US.UTF-8";
        LC_MEASUREMENT = "en_US.UTF-8";
        LC_MONETARY = "en_US.UTF-8";
        LC_NAME = "en_US.UTF-8";
        LC_NUMERIC = "en_US.UTF-8";
        LC_PAPER = "en_US.UTF-8";
        LC_TELEPHONE = "en_US.UTF-8";
        LC_TIME = "en_US.UTF-8";
      };

      # Display / login
      services.xserver.enable = true;
      services.displayManager.sddm.enable = true;

      # Keyboard: single source of truth in modules/_lib/constants.nix
      services.xserver.xkb = {
        inherit (constants.keyboard) layout variant;
      };
      console.useXkbConfig = true;

      # Printing
      services.printing.enable = true;

      # Audio
      services.pulseaudio.enable = false;
      security.rtkit.enable = true;
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
      };

      # User
      users.users.boddah = {
        isNormalUser = true;
        description = "boddah";
        extraGroups = [
          "networkmanager"
          "wheel"
        ];
      };

      # Programs / services
      programs.firefox.enable = true;
      programs.nix-ld.enable = true;
      services.openssh.enable = true;

      environment.systemPackages = with pkgs; [
        git
        nixfmt
        nixd
      ];

      # Do not change after the first install; see `man configuration.nix`.
      system.stateVersion = "26.05";
    };
}
