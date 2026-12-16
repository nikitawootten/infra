{ self, ... }:
{
  flake.homeModules.role-play =
    { pkgs, lib, ... }:
    {
      # PrismLauncher installed via brew cask on MacOS
      home.packages =
        with pkgs;
        [ ]
        ++ lib.lists.optionals pkgs.stdenv.hostPlatform.isLinux [
          prismlauncher
          fractal
          foliate
        ];
    };

  flake.nixosModules.role-play =
    { pkgs, ... }:
    {
      home-manager.sharedModules = [ self.homeModules.role-play ];

      nixpkgs.config.allowUnfree = true;
      programs.steam.enable = true;

      # Thunder store client
      environment.systemPackages = with pkgs; [ r2modman ];
    };

  flake.darwinModules.role-play =
    { ... }:
    {
      home-manager.sharedModules = [ self.homeModules.role-play ];

      homebrew.casks = [
        "steam"
        "prismLauncher"
      ];
    };
}
