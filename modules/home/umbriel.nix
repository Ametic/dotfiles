{ inputs, pkgs, config, lib, ... }:
let
  cfg = config.home.umbriel;
  tomlFormat = pkgs.formats.toml { };

  mkWorkspaceBinds = keys: output:
    lib.listToAttrs (lib.concatLists (lib.imap1 (idx: key:
      let
        suffix = lib.optionalString (output != null) " --output ${output}";
        ws = toString idx;
      in
      [
        { name = "Mod+${key}"; value = "workspace-switch --index ${ws}${suffix}"; }
        { name = "Mod+Shift+${key}"; value = "window-move-to-workspace --index ${ws}${suffix}"; }
      ]
    ) keys));

  workspaceKeybinds =
    if builtins.length cfg.workspaceOutputs == 2 then
      (mkWorkspaceBinds [ "1" "2" "3" "4" "5" ] (builtins.elemAt cfg.workspaceOutputs 0))
      // (mkWorkspaceBinds [ "6" "7" "8" "9" "0" ] (builtins.elemAt cfg.workspaceOutputs 1))
    else
      mkWorkspaceBinds [ "1" "2" "3" "4" "5" "6" "7" "8" "9" "0" ]
        (if cfg.workspaceOutputs == [ ] then null else builtins.head cfg.workspaceOutputs);
in
{
  imports = [ inputs.noctalia.homeModules.default ];

  options.home.umbriel = {
    enable = lib.mkEnableOption "konfiguracja kompozytora Umbriel i Noctalia Shell";

    outputs = lib.mkOption {
      type = lib.types.attrsOf (lib.types.attrsOf lib.types.anything);
      default = { };
      description = "Konfiguracja wyjść (monitorów) kompozytora Umbriel ([output.<nazwa>]).";
    };

    xwaylandPrimaryOutput = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      description = "Główne wyjście dla XWayland (general.xwayland_primary_output).";
    };

    workspaceOutputs = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "Lista wyjść dla skrótów workspace'ów (pusta: aktywne wyjście, 1: 1-10 na wyjściu, 2: 1-5 na pierwszym i 6-0 na drugim).";
    };

    extraKeybinds = lib.mkOption {
      type = lib.types.attrsOf lib.types.anything;
      default = { };
      description = "Dodatkowe lub nadpisujące skróty klawiszowe ([keybinds]).";
    };

    inputDevices = lib.mkOption {
      type = lib.types.listOf (lib.types.attrsOf lib.types.anything);
      default = [ ];
      description = "Konfiguracja konkretnych urządzeń wejściowych ([[input.device]]).";
    };
  };

  config = lib.mkIf cfg.enable {
    programs.noctalia = {
      enable = true;
      settings = {
        shell.font = "JetBrainsMono Nerd Font";
        theme = {
          mode = "dark";
          builtin = "Catppuccin";
        };
      };
    };

    xdg.configFile."umbriel/config.toml".source = tomlFormat.generate "umbriel-config.toml" (
      {
        include = {
          files = [ ];
          optional.files = [ "noctalia.toml" ];
        };

        general = {
          autostart = [
            "noctalia"
            "kitty"
            "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1"
          ];
        } // lib.optionalAttrs (cfg.xwaylandPrimaryOutput != null) {
          xwayland_primary_output = cfg.xwaylandPrimaryOutput;
        };

        appearance = {
          blur = {
            radius = 3;
          };
        };

        input = {
          keyboard = {
            layout = "pl";
          };
          mouse = {
            accel_profile = "flat";
          };
          focus = {
            follows_mouse = "sloppy";
            hover_raises = false;
          };
        } // lib.optionalAttrs (cfg.inputDevices != [ ]) {
          device = cfg.inputDevices;
        };

        keybinds = {
          # Applications and session
          "Mod+Return" = { action = "spawn kitty"; repeat = false; };
          "Mod+Shift+Return" = "spawn noctalia msg panel-toggle launcher";
          "Mod+Q" = { action = "window-close"; repeat = false; };
          "Mod+W" = { action = "spawn floorp"; repeat = false; };
          "Mod+Escape" = "session-quit";
          "Mod+Shift+Escape" = {
            action = "shortcuts-inhibit-toggle";
            allow_when_inhibited = true;
            repeat = false;
          };
          "Mod+Shift+Print" = { action = "spawn framr"; repeat = false; };

          # Media, volume and brightness
          "XF86AudioRaiseVolume" = { action = "spawn noctalia msg volume-up"; allow_when_locked = true; };
          "XF86AudioLowerVolume" = { action = "spawn noctalia msg volume-down"; allow_when_locked = true; };
          "XF86AudioMute" = { action = "spawn noctalia msg volume-mute"; allow_when_locked = true; repeat = false; };
          "XF86AudioPlay" = { action = "spawn noctalia msg media toggle"; allow_when_locked = true; repeat = false; };
          "XF86AudioNext" = { action = "spawn noctalia msg media next"; allow_when_locked = true; };
          "XF86AudioPrev" = { action = "spawn noctalia msg media previous"; allow_when_locked = true; };
          "XF86MonBrightnessUp" = { action = "spawn noctalia msg brightness-up"; allow_when_locked = true; };
          "XF86MonBrightnessDown" = { action = "spawn noctalia msg brightness-down"; allow_when_locked = true; };

          # Focus and movement
          "Mod+Left" = "window-focus-left";
          "Mod+Down" = "window-focus-down";
          "Mod+Up" = "window-focus-up";
          "Mod+Right" = "window-focus-right";
          "Mod+H" = "window-focus-left";
          "Mod+J" = "window-focus-down";
          "Mod+K" = "window-focus-up";
          "Mod+L" = "window-focus-right";
          "Mod+F1" = "window-focus-next";
          "Mod+Shift+Left" = "column-move-left";
          "Mod+Shift+Down" = "window-move-down";
          "Mod+Shift+Up" = "window-move-up";
          "Mod+Shift+Right" = "column-move-right";

          # Window state and layout
          "Mod+T" = { action = "window-toggle-floating"; repeat = false; };
          "Mod+Shift+T" = { action = "window-focus-switch-floating"; repeat = false; };
          "Mod+P" = { action = "window-toggle-pinned"; repeat = false; };
          "Mod+M" = { action = "window-toggle-maximize-to-edges"; repeat = false; };
          "Mod+F" = { action = "window-toggle-fullscreen"; repeat = false; };
          "Mod+Ctrl+F" = { action = "window-toggle-maximize"; repeat = false; };
          "Mod+R" = "window-cycle-primary-extent";
          "Mod+Shift+R" = "window-cycle-primary-extent-back";
          "Mod+Minus" = "window-modify-primary-extent -0.02";
          "Mod+Equal" = "window-modify-primary-extent +0.02";
          "Mod+Ctrl+Minus" = "window-modify-secondary-extent -0.02";
          "Mod+Ctrl+Equal" = "window-modify-secondary-extent +0.02";
          "Mod+Comma" = "window-consume-left";
          "Mod+Period" = "window-consume-right";
          "Mod+Ctrl+Comma" = "window-consume-from-left";
          "Mod+Ctrl+Period" = "window-consume-from-right";
          "Mod+Alt+Right" = "column-focus-tab-next";
          "Mod+Alt+Left" = "column-focus-tab-previous";
          "Mod+WheelUp" = "window-focus-left";
          "Mod+WheelDown" = "window-focus-right";
          "Mod+O" = { action = "overview-toggle"; repeat = false; };

          # Scratchpad
          "Mod+Shift+Space" = { action = "window-move-to-scratchpad"; repeat = false; };
          "Mod+Space" = "scratchpad-toggle";
          "Mod+Ctrl+Space" = { action = "window-restore-from-scratchpad"; repeat = false; };
          "Mod+Tab" = "scratchpad-focus-next";
        } // workspaceKeybinds // cfg.extraKeybinds;

        layout = {
          mode = "dwindle";
        };

        window_rule = [
          {
            blur = true;
          }
          {
            match.app_id = "^dev.noctalia.Noctalia$";
            default_floating = true;
            default_floating_size_px = {
              width = 1020;
              height = 900;
            };
          }
          {
            match.app_id = "^dev.noctalia.UmbrielSharePicker$";
            default_floating = true;
            default_floating_size_px = {
              width = 800;
              height = 600;
            };
          }
          {
            match.title = "^(Picture-in-Picture|Picture in picture)$";
            default_floating = true;
            default_maximize = false;
            default_position = {
              x = 20;
              y = 20;
              anchor = "bottom_right";
            };
          }
          {
            match.title = "^notificationtoasts_.+_desktop";
            default_position = {
              x = 0;
              y = 0;
              anchor = "bottom_right";
            };
            default_focused = false;
            default_pinned = true;
          }
        ];

        layer_rule = [
          {
            match.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^\"]*)$";
            blur = true;
            blur_ignore_alpha = 0.5;
            blur_popups = true;
          }
          {
            match.namespace = "^noctalia-(notification|dock|panel|attached-panel|osd)$";
            blur_optimized = false;
          }
        ];

        hot_corners.top_left = {
          enabled = true;
          delay_ms = 500;
          action = "overview-open";
        };
      }
      // lib.optionalAttrs (cfg.outputs != { }) {
        output = cfg.outputs;
      }
    );
  };
}
