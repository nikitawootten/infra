{ inputs, ... }:
{
  flake.nixosModules.umbriel-greeter =
    { config, lib, ... }:
    {
      imports = [ inputs.noctalia-greeter.nixosModules.default ];

      options.personal.umbriel.greeterSettings = lib.mkOption {
        type = lib.types.attrs;
        default = { };
        description = ''
          Host-specific `greeter.toml` settings, merged over the defaults.
        '';
      };

      config.services.displayManager.noctalia-greeter = {
        enable = true;
        settings = lib.recursiveUpdate {
          session.default = "Umbriel";
          user.default = config.personal.user.name;
          appearance = {
            scheme = "Tokyo-Night";
            theme_mode = "dark";
            password_style = "random";
          };
          keyboard = {
            layout = "us,ru";
            options = "grp:win_space_toggle,caps:escape";
          };
          cursor = {
            theme = "Adwaita";
            size = 24;
          };
        } config.personal.umbriel.greeterSettings;
      };
    };
}
