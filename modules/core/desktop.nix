{ pkgs, config, lib, inputs, ... }:
let
  cfg = config.core.desktop;
  sddm-astronaut = pkgs.sddm-astronaut;
in
{
  imports = [ inputs.umbriel.nixosModules.default ];

  options.core.desktop = {
    enable = lib.mkEnableOption "środowisko graficzne (SDDM + Plasma 6, GNOME i/lub Umbriel)";
    plasma.enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Sesja KDE Plasma 6.";
    };
    gnome.enable = lib.mkEnableOption "środowisko graficzne GNOME";
    umbriel.enable = lib.mkEnableOption "kompozytor Umbriel z Noctalia Shell";
  };

  config = lib.mkIf cfg.enable (lib.mkMerge [
    {
      services = {
        xserver = {
          enable = true;
          xkb.layout = "pl";
          xkb.variant = "";
        };
        displayManager = {
          sddm = {
            enable = true;
            wayland.enable = true;
            theme = "sddm-astronaut-theme";
            extraPackages = [ sddm-astronaut ];
          };
        };
      };
      environment.systemPackages = [ sddm-astronaut ];
    }
    (lib.mkIf cfg.plasma.enable {
      services.desktopManager.plasma6.enable = true;
    })
    (lib.mkIf cfg.gnome.enable {
      services.desktopManager.gnome.enable = true;
      services.udev.packages = [ pkgs.gnome-settings-daemon ];
      environment.systemPackages = with pkgs; [
        gnome-tweaks
        gnome-extension-manager
      ];
    })
    (lib.mkIf cfg.umbriel.enable {
      programs.umbriel.enable = true;
    })
  ]);
}
