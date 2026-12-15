{ self, inputs, ... }:
{
  flake.nixosModules.umbriel =
    { config, lib, ... }:
    {
      imports = [
        inputs.umbriel.nixosModules.default
        self.nixosModules.sound
        self.nixosModules.umbriel-noctalia
        self.nixosModules.umbriel-greeter
        self.nixosModules.umbriel-desktop
        self.nixosModules.umbriel-peck
      ];

      options.personal.umbriel.extraSettings = lib.mkOption {
        type = lib.types.attrs;
        default = { };
        description = "Host-specific Umbriel settings";
      };

      config = {
        programs.umbriel.enable = true;
        environment.sessionVariables.NIXOS_OZONE_WL = "1";

        home-manager.sharedModules = [
          {
            imports = [
              inputs.umbriel.homeModules.default
              self.homeModules.umbriel-binds
              self.homeModules.umbriel-window-rules
            ];
            programs.umbriel = {
              enable = true;
              package = config.programs.umbriel.package;
              settings = lib.mkMerge [
                {
                  include.optional.files = [ "~/.config/umbriel/noctalia.toml" ];
                  general.focus_on_activate = true;
                  workspaces.back_and_forth = true;
                  overview.spread = {
                    all_workspaces = false;
                    all_outputs = false;
                  };
                  layout = {
                    mode = "scrolling";
                    gap = 8;
                    extent_presets = [
                      0.333
                      0.5
                      0.667
                    ];
                    scrolling.default_extent_fraction = 0.5;
                  };
                  appearance = {
                    prefer_no_csd = true;
                    border_width = 4;
                    corner_radius = 8;
                    tab_bar = {
                      style = "indicator";
                      gap = 0;
                    };
                  };
                  input = {
                    focus = {
                      follows_mouse = "sloppy";
                      hover_raises = false;
                    };
                    keyboard = {
                      layout = "us,ru";
                      options = "grp:win_space_toggle,caps:escape";
                    };
                    mouse.scroll_factor = 0.5;
                    touchpad = {
                      natural_scroll = true;
                      disable_while_typing = true;
                      drag_lock = "sticky";
                      tap = true;
                    };
                  };
                }
                config.personal.umbriel.extraSettings
              ];
            };
          }
        ];
      };
    };
}
