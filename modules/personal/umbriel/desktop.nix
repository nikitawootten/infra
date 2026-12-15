{ self, ... }:
{
  flake.nixosModules.umbriel-desktop =
    { pkgs, ... }:
    {
      programs.yubikey-touch-detector.enable = true;

      services.gnome.sushi.enable = true;
      services.gnome.gnome-keyring.enable = true;
      services.gvfs.enable = true;

      # Keep Umbriel's portals and expose GNOME Keyring to sandboxed apps.
      xdg.portal.config.umbriel = {
        default = [
          "umbriel"
          "gtk"
        ];
        "org.freedesktop.impl.portal.FileChooser" = [
          "luciole"
          "gtk"
        ];
        "org.freedesktop.impl.portal.Secret" = "gnome-keyring";
      };

      environment.systemPackages = [
        pkgs.file-roller
        pkgs.nautilus
        pkgs.papers
        pkgs.simple-scan
        pkgs.loupe
        pkgs.showtime
        pkgs.snapshot
        pkgs.pavucontrol
        pkgs.glib
        pkgs.wl-clipboard
      ];

      hardware.brillo.enable = true;

      services.upower.enable = true;
      services.power-profiles-daemon.enable = true;

      home-manager.sharedModules = [
        {
          imports = [
            self.homeModules.fonts
            self.homeModules.ghostty
          ];

          home.packages = [ pkgs.fastfetch ];

          services.ssh-agent.enable = true;

          services.udiskie.enable = true;

          home.file.".face".source = pkgs.fetchurl {
            url = "https://avatars.githubusercontent.com/u/8916363";
            sha256 = "sha256-8hO46RoG4rCrB+bkIBAx/AU16jyQ6T9s5kopO6KLFo0=";
          };

          dconf.settings."org/gnome/desktop/interface".icon-theme = "Adwaita";

          gtk = {
            enable = true;
            # Noctalia's GTK hook swaps this between adw-gtk3 and adw-gtk3-dark.
            theme = {
              package = pkgs.adw-gtk3;
              name = "adw-gtk3";
            };
            # GTK4 apps ignore Noctalia's colors if a theme is set here.
            gtk4.theme = null;
            iconTheme = {
              package = pkgs.adwaita-icon-theme;
              name = "Adwaita";
            };
          };
        }
      ];
    };
}
