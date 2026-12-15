{ ... }:
{
  flake.homeModules.umbriel-window-rules = {
    programs.umbriel.settings.window_rule = [
      {
        match.layout = "stacking";
        title_bar = "on";
      }
      {
        match.is_focused = false;
        opacity = 0.95;
      }
      {
        match.title = "^(floatme|Authentication Required)$";
        default_floating = true;
      }
      {
        match = {
          app_id = "^firefox$";
          title = "^Picture-in-Picture$";
        };
        default_floating = true;
        default_position = {
          x = 32;
          y = 32;
          anchor = "bottom_right";
        };
        default_floating_size_px = {
          width = 480;
          height = 270;
        };
      }
      {
        match = {
          app_id = "^steam$";
          title = "^notificationtoasts_[0-9]+_desktop$";
        };
        default_position = {
          x = 10;
          y = 10;
          anchor = "bottom_right";
        };
        default_focused = false;
      }
      {
        match.app_id = "^dev\\.noctalia\\.(Noctalia|UmbrielSharePicker|UmbrielShortcuts)$";
        default_floating = true;
      }
    ];
  };
}
