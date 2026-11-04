{ pkgs, config, lib, username ? "jakub", ... }:
let
  cfg = config.core.flatpak;
in
{
  options.core.flatpak = {
    enable = lib.mkEnableOption "wsparcie dla Flatpaka";
    packages = lib.mkOption {
      type = lib.types.listOf lib.types.anything;
      default = [ ];
      description = "Lista pakietów Flatpak instalowanych na danym hoście.";
    };
  };

  config = lib.mkIf cfg.enable {
    services.flatpak = {
      enable = true;
      packages = cfg.packages;
      update.onActivation = true;
    };

    systemd.tmpfiles.rules = [
      "d /var/lib/flatpak/exports/share/applications 0755 root root - -"
      "d /var/lib/flatpak/exports/share/icons 0755 root root - -"
    ];

    systemd.services.flatpak-managed-install = {
      restartTriggers = [ ( builtins.toJSON cfg.packages ) ];
      serviceConfig.RemainAfterExit = true;
      postStart = ''
        ${pkgs.desktop-file-utils}/bin/update-desktop-database /var/lib/flatpak/exports/share/applications || true
        ${pkgs.gtk3}/bin/gtk-update-icon-cache -f -t /var/lib/flatpak/exports/share/icons/hicolor || true
        if [ -x "${pkgs.kdePackages.kservice}/bin/kbuildsycoca6" ]; then
          ${pkgs.systemd}/bin/machinectl shell --uid=${username} .host ${pkgs.kdePackages.kservice}/bin/kbuildsycoca6 >/dev/null 2>&1 || true
        fi
      '';
    };
  };
}
