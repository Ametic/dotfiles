{ pkgs, config, lib, ... }:
let
  cfg = config.home.gnome;
  defaultExtensions = with pkgs.gnomeExtensions; [
    appindicator
    blur-my-shell
    caffeine
    clipboard-indicator
    dash-to-dock
    tiling-shell
    user-themes
  ];
in
{
  options.home.gnome = {
    enable = lib.mkEnableOption "konfiguracja GNOME i wtyczek GNOME Shell";

    extensions = lib.mkOption {
      type = lib.types.listOf lib.types.package;
      default = defaultExtensions;
      description = "Lista wtyczek GNOME Shell do zainstalowania i aktywowania.";
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = cfg.extensions;

    dconf.settings = {
      "org/gnome/shell" = {
        disable-user-extensions = false;
        enabled-extensions = map (ext: ext.extensionUuid) cfg.extensions;
      };
    };
  };
}
