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
      plasma.enable = true;
      gnome.enable = false;
      umbriel.enable = false;
    };
    drivers = {
      enable = true;
      amd.enable = true;
      intel.enable = false;
      qmk.enable = true;
      xone.enable = true;
      docker.enable = true;
    };
    flatpak.enable = true;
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
      rocmSupport = true;
    };
    cava.enable = true;
    fastfetch.enable = true;
    git.enable = true;
    gnome.enable = false;
    gtk.enable = true;
    htop.enable = true;
    kitty.enable = true;
    nixcord.enable = false;
    nvchad.enable = true;
    plasma.enable = true;
    stylix.enable = true;
    umbriel = {
      enable = true;
      xwaylandPrimaryOutput = "DP-2";
      workspaceOutputs = [ "DP-2" "HDMI-A-1" ];
      outputs = {
        DP-2 = {
          mode = "1920x1080@180.000";
          position = [ 0 0 ];
          scale = 1.0;
        };
        HDMI-A-1 = {
          mode = "1920x1080@72.000";
          position = [ 1920 0 ];
          scale = 1.0;
        };
      };
    };
    vscode.enable = true;
    xdg.enable = true;
    zsh.enable = true;
    zshrc-personal.enable = true;
  };
}
