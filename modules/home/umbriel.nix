{ inputs, pkgs, config, lib, ... }:
let
  cfg = config.home.umbriel;
  tomlFormat = pkgs.formats.toml { };
in
{
  imports = [ inputs.noctalia.homeModules.default ];

  options.home.umbriel = {
    enable = lib.mkEnableOption "konfiguracja kompozytora Umbriel i Noctalia Shell";
  };

  config = lib.mkIf cfg.enable {
    programs.noctalia = {
      enable = true;
      settings = {
        shell.font = "JetBrainsMono Nerd Font";
        theme = {
          mode = "dark";
          source = "builtin";
          builtin = "Catppuccin";
        };
      };
    };

    xdg.configFile."umbriel/config.toml".source = tomlFormat.generate "umbriel-config.toml" {
      general.autostart = [ "noctalia" ];

      appearance = {
        prefer_no_csd = true;
        border_width = 2;
        corner_radius = 10;
        blur = {
          enabled = true;
          optimized = true;
          passes = 2;
          radius = 3;
          noise = 0.02;
          brightness = 0.9;
          contrast = 0.9;
          saturation = 1.1;
        };
      };

      keybinds = {
        "Mod+Return" = { action = "spawn kitty"; repeat = false; };
        "Mod" = "spawn noctalia msg panel-toggle launcher";
        "Mod+Q" = { action = "window-close"; repeat = false; };
        "Mod+Escape" = "session-quit";
        "XF86AudioRaiseVolume" = { action = "spawn noctalia msg volume-up"; allow_when_locked = true; };
        "XF86AudioLowerVolume" = { action = "spawn noctalia msg volume-down"; allow_when_locked = true; };
        "XF86AudioMute" = { action = "spawn noctalia msg volume-mute"; allow_when_locked = true; repeat = false; };
        "XF86AudioPlay" = { action = "spawn noctalia msg media toggle"; allow_when_locked = true; repeat = false; };
        "XF86AudioNext" = { action = "spawn noctalia msg media next"; allow_when_locked = true; };
        "XF86AudioPrev" = { action = "spawn noctalia msg media previous"; allow_when_locked = true; };
        "XF86MonBrightnessUp" = { action = "spawn noctalia msg brightness-up"; allow_when_locked = true; };
        "XF86MonBrightnessDown" = { action = "spawn noctalia msg brightness-down"; allow_when_locked = true; };
      };

      window_rule = [
        { blur = true; blur_optimized = true; }
        { match.app_id = "^dev.noctalia.Noctalia$"; default_floating = true; }
      ];
    };
  };
}
