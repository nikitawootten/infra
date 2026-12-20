{ inputs, ... }:
{
  flake.nixosModules.umbriel-peck =
    { pkgs, lib, ... }:
    let
      peck = inputs.peck.packages.${pkgs.stdenv.hostPlatform.system}.default;
    in
    {
      environment.systemPackages = [ peck ];
      services.gnome.at-spi2-core.enable = true;

      home-manager.sharedModules = [
        {
          systemd.user.services.peck = {
            Unit = {
              Description = "peck activation daemon";
              After = [
                "graphical-session.target"
                "at-spi-dbus-bus.service"
              ];
              Wants = [ "at-spi-dbus-bus.service" ];
              PartOf = [ "graphical-session.target" ];
            };
            Service = {
              ExecStart = "${lib.getExe peck} daemon";
              Restart = "on-failure";
              RestartSec = 2;
            };
            Install.WantedBy = [ "graphical-session.target" ];
          };

          dconf.settings."org/gnome/desktop/interface".toolkit-accessibility = true;

          programs.umbriel.settings.keybinds."Mod+Shift+Space" = "spawn peck activate";
        }
      ];
    };
}
