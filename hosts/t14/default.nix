{ ... }:
{
  imports = [
    ./hardware.nix
    ./packages.nix
    ../../modules/core
  ];

  core = {
    boot.enable = true;
    desktop = {
      enable = true;
      plasma.enable = false;
      gnome.enable = true;
      umbriel.enable = false;
    };
    drivers = {
      enable = true;
      amd.enable = true;
      intel.enable = false;
      qmk.enable = false;
      xone.enable = false;
      docker.enable = false;
    };
    flatpak.enable = false;
    fonts.enable = true;
    gaming.enable = true;
    network.enable = true;
    packages.enable = true;
    security.enable = true;
    services.enable = true;
    stylix.enable = true;
    system.enable = true;
    user.enable = true;
  };

  home = {
    bash.enable = false;
    bashrc-personal.enable = true;
    btop = {
      enable = true;
      rocmSupport = false;
    };
    cava.enable = true;
    fastfetch.enable = true;
    git.enable = true;
    gnome.enable = true;
    gtk.enable = true;
    htop.enable = true;
    kitty.enable = true;
    nixcord.enable = false;
    nvchad.enable = true;
    plasma.enable = true;
    stylix.enable = true;
    umbriel = {
      enable = false;
      outputs = { 
        eDP-1 = {
          mode = "1920x1080@60.000";
          position = [ 0 0 ];
          scale = 1.0;
        };
      };
      inputDevices = [
        {
          name = "TPPS/2 Elan TrackPoint";
          accel_profile = "flat";
          sensitivity = 0.0;
        }
      ];
    };
    vscode.enable = true;
    xdg.enable = true;
    zsh.enable = true;
    zshrc-personal.enable = true;
  };
}

