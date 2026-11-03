{ inputs, pkgs, config, lib, ... }:
let
  cfg = config.home.plasma;
in
{
  imports = [ inputs.plasma-manager.homeModules.plasma-manager ];

  options.home.plasma = {
    enable = lib.mkEnableOption "zarządzanie konfiguracją KDE Plasma przez plasma-manager";
  };

  config = lib.mkIf cfg.enable {
    home.packages = [
      inputs.plasma-manager.packages.${pkgs.stdenv.hostPlatform.system}.rc2nix
    ];

    programs.plasma = {
      enable = true;

      shortcuts = {
        "KDE Keyboard Layout Switcher" = {
          "Switch to Last-Used Keyboard Layout" = "Meta+Alt+L";
          "Switch to Next Keyboard Layout" = "Meta+Alt+K";
        };

        kmix = {
          decrease_microphone_volume = "Microphone Volume Down";
          decrease_volume = "Volume Down";
          decrease_volume_small = "Shift+Volume Down";
          increase_microphone_volume = "Microphone Volume Up";
          increase_volume = "Volume Up";
          increase_volume_small = "Shift+Volume Up";
          mic_mute = [ "Microphone Mute" "Meta+Volume Mute" ];
          mute = "Volume Mute";
        };

        ksmserver = {
          "Lock Session" = [ "Screensaver" "Meta+L" ];
          "Log Out" = "Ctrl+Alt+Del";
        };

        kwin = {
          "Activate Window Demanding Attention" = "Meta+Ctrl+A";
          "Edit Tiles" = "Meta+T";
          Expose = [ "Ctrl+F9" "Meta+F9" ];
          ExposeAll = [ "Launch (C)" "Ctrl+F10" "Meta+F10" ];
          ExposeClass = [ "Ctrl+F7" "Meta+F7" ];
          "Grid View" = "Meta+G";
          "Kill Window" = "Meta+Ctrl+Esc";
          MoveMouseToCenter = "Meta+F6";
          MoveMouseToFocus = "Meta+F5";
          Overview = "Meta+W";
          "Show Desktop" = "Meta+D";
          "Switch One Desktop Down" = "Meta+Ctrl+Down";
          "Switch One Desktop Up" = "Meta+Ctrl+Up";
          "Switch One Desktop to the Left" = "Meta+Ctrl+Left";
          "Switch One Desktop to the Right" = "Meta+Ctrl+Right";
          "Switch Window Down" = "Meta+Alt+Down";
          "Switch Window Left" = "Meta+Alt+Left";
          "Switch Window Right" = "Meta+Alt+Right";
          "Switch Window Up" = "Meta+Alt+Up";
          "Switch to Desktop 1" = [ "Ctrl+F1" "Meta+F1" ];
          "Switch to Desktop 2" = [ "Ctrl+F2" "Meta+F2" ];
          "Switch to Desktop 3" = [ "Ctrl+F3" "Meta+F3" ];
          "Switch to Desktop 4" = [ "Ctrl+F4" "Meta+F4" ];
          "Walk Through Windows" = [ "Alt+Tab" "Meta+Tab" ];
          "Walk Through Windows (Reverse)" = [ "Alt+Shift+Tab" "Meta+Shift+Tab" ];
          "Walk Through Windows of Current Application" = [ "Alt+`" "Meta+`" ];
          "Walk Through Windows of Current Application (Reverse)" = [ "Alt+~" "Meta+~" ];
          "Window Close" = "Alt+F4";
          "Window Maximize" = "Meta+PgUp";
          "Window Minimize" = "Meta+PgDown";
          "Window One Desktop Down" = "Meta+Ctrl+Shift+Down";
          "Window One Desktop Up" = "Meta+Ctrl+Shift+Up";
          "Window One Desktop to the Left" = "Meta+Ctrl+Shift+Left";
          "Window One Desktop to the Right" = "Meta+Ctrl+Shift+Right";
          "Window Operations Menu" = "Alt+F3";
          "Window Quick Tile Bottom" = "Meta+Down";
          "Window Quick Tile Left" = "Meta+Left";
          "Window Quick Tile Right" = "Meta+Right";
          "Window Quick Tile Top" = "Meta+Up";
          "Window Restore" = "Meta+Backspace";
          "Window to Next Screen" = "Meta+Shift+Right";
          "Window to Previous Screen" = "Meta+Shift+Left";
          disableInputCapture = "Meta+Shift+Esc";
          view_actual_size = "Meta+0";
          view_zoom_in = [ "Meta++" "Meta+=" ];
          view_zoom_out = "Meta+-";
        };

        mediacontrol = {
          nextmedia = "Media Next";
          pausemedia = "Media Pause";
          playpausemedia = "Media Play";
          previousmedia = "Media Previous";
          seekbackwardmedia = "Media Rewind";
          seekforwardmedia = "Media Fast Forward";
          stopmedia = "Media Stop";
        };

        org_kde_powerdevil = {
          "Decrease Keyboard Brightness" = "Keyboard Brightness Down";
          "Decrease Screen Brightness" = "Monitor Brightness Down";
          "Decrease Screen Brightness Small" = "Shift+Monitor Brightness Down";
          Hibernate = "Hibernate";
          "Increase Keyboard Brightness" = "Keyboard Brightness Up";
          "Increase Screen Brightness" = "Monitor Brightness Up";
          "Increase Screen Brightness Small" = "Shift+Monitor Brightness Up";
          PowerDown = "Power Down";
          PowerOff = "Power Off";
          Sleep = "Sleep";
          "Toggle Keyboard Backlight" = "Keyboard Light On/Off";
          powerProfile = [ "Battery" "Meta+B" ];
        };

        plasmashell = {
          "activate application launcher" = [ "Meta" "Alt+F1" ];
          "activate next task manager entry" = "Meta+Ctrl+PgDown";
          "activate previous task manager entry" = "Meta+Ctrl+PgUp";
          "activate task manager entry 1" = "Meta+1";
          "activate task manager entry 2" = "Meta+2";
          "activate task manager entry 3" = "Meta+3";
          "activate task manager entry 4" = "Meta+4";
          "activate task manager entry 5" = "Meta+5";
          "activate task manager entry 6" = "Meta+6";
          "activate task manager entry 7" = "Meta+7";
          "activate task manager entry 8" = "Meta+8";
          "activate task manager entry 9" = "Meta+9";
          clipboard_action = "Meta+Ctrl+X";
          cycle-panels = "Meta+Alt+P";
          "manage activities" = "Meta+Q";
          "move active task to left" = "Meta+Ctrl+Shift+PgUp";
          "move active task to right" = "Meta+Ctrl+Shift+PgDown";
          "next activity" = "Meta+A";
          "previous activity" = "Meta+Shift+A";
          "show dashboard" = "Ctrl+F12";
          show-on-mouse-pos = "Meta+V";
        };
      };

      configFile = {
        dolphinrc."KFileDialog Settings" = {
          "Places Icons Auto-resize" = false;
          "Places Icons Static Size" = 22;
        };

        katerc = {
          General = {
            "Days Meta Infos" = 30;
            "Save Meta Infos" = true;
            "Show Full Path in Title" = false;
            "Show Menu Bar" = true;
            "Show Status Bar" = true;
            "Show Tab Bar" = true;
            "Show Url Nav Bar" = true;
          };
          "KTextEditor Renderer" = {
            "Animate Bracket Matching" = false;
            "Auto Color Theme Selection" = true;
            "Color Theme" = "Catppuccin Mocha";
            "Line Height Multiplier" = 1;
            "Show Indentation Lines" = false;
            "Show Whole Bracket Expression" = false;
            "Word Wrap Marker" = false;
          };
          filetree = {
            editShade = "78,88,128";
            listMode = false;
            middleClickToClose = false;
            shadingEnabled = true;
            showCloseButton = false;
            showFullPathOnRoots = false;
            showToolbar = true;
            sortRole = 0;
            viewShade = "78,88,128";
          };
        };

        kcminputrc = {
          "Libinput/14139/4160/Compx MAD 8K DONGLE".PointerAccelerationProfile = 1;
          "Libinput/14139/4171/compx MAD R+".PointerAccelerationProfile = 1;
        };

        kded5rc.Module-device_automounter.autoload = false;

        kdeglobals = {
          KDE = {
            contrast = 7;
            frameContrast = 0.2;
          };
          "KFileDialog Settings" = {
            "Allow Expansion" = false;
            "Automatically select filename extension" = true;
            "Breadcrumb Navigation" = true;
            "Decoration position" = 2;
            "Show Full Path" = false;
            "Show Inline Previews" = true;
            "Show Preview" = false;
            "Show Speedbar" = true;
            "Show hidden files" = false;
            "Sort by" = "Name";
            "Sort directories first" = true;
            "Sort hidden files last" = false;
            "Sort reversed" = false;
            "Speedbar Width" = 137;
            "View Style" = "DetailTree";
          };
          WM = {
            activeBackground = "30,30,46";
            activeBlend = "249,226,175";
            activeForeground = "192,202,245";
            inactiveBackground = "30,30,46";
            inactiveBlend = "108,112,134";
            inactiveForeground = "192,202,245";
          };
        };

        kiorc.Confirmations.ConfirmEmptyTrash = true;

        kscreenlockerrc.Daemon = {
          Autolock = false;
          Timeout = 0;
        };

        ksmserverrc.General.loginMode = "emptySession";

        kwalletrc.Wallet."First Use" = false;

        kwinrc = {
          Desktops = {
            Number = 1;
            Rows = 1;
          };
          EdgeBarrier = {
            CornerBarrier = false;
            EdgeBarrier = 0;
          };
          Effect-overview.BorderActivate = 9;
          Xwayland.Scale = 1;
        };

        plasma-localerc.Formats.LANG = "pl_PL.UTF-8";

        spectaclerc = {
          ImageSave.translatedScreenshotsFolder = "Zrzuty ekranu";
          VideoSave.translatedScreencastsFolder = "Nagranie ekranu";
        };
      };
    };
  };
}
