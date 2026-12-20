{ ... }:
{
  flake.homeModules.umbriel-binds = {
    programs.umbriel.settings.keybinds = {
      "Mod+Space" = "keyboard-layout-next";
      "Mod+Shift+E" = "session-quit";
      "Mod+Shift+Slash" = "cheatsheet-toggle";
      "Mod+Shift+Q" = "window-close";
      "Mod+D" = "spawn noctalia msg panel-toggle launcher";
      "Mod+V" = "spawn noctalia msg panel-toggle clipboard";
      "Mod+T" = "spawn nautilus --new-window";
      "Mod+Return" = "spawn ghostty +new-window";
      "Mod+Shift+Return" = "spawn ghostty --title=floatme";
      "Print" = "spawn noctalia msg screenshot-region";
      "Ctrl+Print" = "spawn noctalia msg screenshot-fullscreen";
      "Ctrl+Shift+Print" = "spawn noctalia msg screenshot-window";
      "Mod+Alt+L" = "spawn noctalia msg session lock";
      "Mod+Home" = "column-focus-first";
      "Mod+End" = "column-focus-last";
      "Mod+Ctrl+Home" = "column-move-to-first";
      "Mod+Ctrl+End" = "column-move-to-last";
      "Mod+Comma" = "window-consume-from-right";
      "Mod+Period" = "window-consume-or-expel-right";
      "Mod+R" = "window-cycle-primary-extent";
      "Mod+Shift+R" = "window-set-secondary-extent 1.0";
      "Mod+F" = "window-toggle-maximize";
      "Mod+Shift+F" = "window-toggle-fullscreen";
      "Mod+C" = "column-center";
      "Mod+Minus" = "window-modify-primary-extent -0.1";
      "Mod+Equal" = "window-modify-primary-extent +0.1";
      "Mod+Shift+Minus" = "window-modify-secondary-extent -0.1";
      "Mod+Shift+Equal" = "window-modify-secondary-extent +0.1";
      "Mod+W" = "column-toggle-tabbed";
      "Mod+Grave" = "overview-toggle";
      "Mod+Shift+Grave" = "overview-toggle spread";
      "Mod+Tab" = "window-focus-switch-floating";
      "Mod+Shift+Tab" = "window-toggle-floating";
      "Mod+Shift+N" = "spawn noctalia msg panel-toggle control-center notifications";
      "Mod+BracketLeft" = "window-consume-or-expel-left";
      "Mod+BracketRight" = "window-consume-or-expel-right";
      "Mod+Left" = "window-focus-or-output-left";
      "Mod+Ctrl+Left" = "window-move-or-output-left";
      "Mod+H" = "window-focus-or-output-left";
      "Mod+Ctrl+H" = "window-move-or-output-left";
      "Mod+Down" = "window-focus-or-workspace-down";
      "Mod+Ctrl+Down" = "window-move-or-workspace-down";
      "Mod+J" = "window-focus-or-workspace-down";
      "Mod+Ctrl+J" = "window-move-or-workspace-down";
      "Mod+Up" = "window-focus-or-workspace-up";
      "Mod+Ctrl+Up" = "window-move-or-workspace-up";
      "Mod+K" = "window-focus-or-workspace-up";
      "Mod+Ctrl+K" = "window-move-or-workspace-up";
      "Mod+Right" = "window-focus-or-output-right";
      "Mod+Ctrl+Right" = "window-move-or-output-right";
      "Mod+L" = "window-focus-or-output-right";
      "Mod+Ctrl+L" = "window-move-or-output-right";
      "Mod+1" = "workspace-switch --index 1";
      "Mod+Ctrl+1" = "column-move-to-workspace --index 1";
      "Mod+2" = "workspace-switch --index 2";
      "Mod+Ctrl+2" = "column-move-to-workspace --index 2";
      "Mod+3" = "workspace-switch --index 3";
      "Mod+Ctrl+3" = "column-move-to-workspace --index 3";
      "Mod+4" = "workspace-switch --index 4";
      "Mod+Ctrl+4" = "column-move-to-workspace --index 4";
      "Mod+5" = "workspace-switch --index 5";
      "Mod+Ctrl+5" = "column-move-to-workspace --index 5";
      "Mod+6" = "workspace-switch --index 6";
      "Mod+Ctrl+6" = "column-move-to-workspace --index 6";
      "Mod+7" = "workspace-switch --index 7";
      "Mod+Ctrl+7" = "column-move-to-workspace --index 7";
      "Mod+8" = "workspace-switch --index 8";
      "Mod+Ctrl+8" = "column-move-to-workspace --index 8";
      "Mod+9" = "workspace-switch --index 9";
      "Mod+Ctrl+9" = "column-move-to-workspace --index 9";
      "Mod+WheelDown" = "workspace-next";
      "Mod+Ctrl+WheelDown" = "column-move-to-workspace-next";
      "Mod+WheelUp" = "workspace-previous";
      "Mod+Ctrl+WheelUp" = "column-move-to-workspace-previous";
      "Mod+WheelRight" = "window-focus-right";
      "Mod+Ctrl+WheelRight" = "column-move-right";
      "Mod+WheelLeft" = "window-focus-left";
      "Mod+Ctrl+WheelLeft" = "column-move-left";
      "Mod+Shift+WheelDown" = "window-focus-right";
      "Mod+Ctrl+Shift+WheelDown" = "column-move-right";
      "Mod+Shift+WheelUp" = "window-focus-left";
      "Mod+Ctrl+Shift+WheelUp" = "column-move-left";
      "XF86AudioRaiseVolume" = {
        action = "spawn noctalia msg volume-up";
        allow_when_locked = true;
        repeat = true;
      };
      "XF86AudioLowerVolume" = {
        action = "spawn noctalia msg volume-down";
        allow_when_locked = true;
        repeat = true;
      };
      "XF86AudioMute" = {
        action = "spawn noctalia msg volume-mute";
        allow_when_locked = true;
        repeat = false;
      };
      "XF86AudioMicMute" = {
        action = "spawn noctalia msg mic-mute";
        allow_when_locked = true;
        repeat = false;
      };
      "XF86MonBrightnessUp" = {
        action = "spawn noctalia msg brightness-up";
        allow_when_locked = true;
        repeat = true;
      };
      "XF86MonBrightnessDown" = {
        action = "spawn noctalia msg brightness-down";
        allow_when_locked = true;
        repeat = true;
      };
    };
  };
}
