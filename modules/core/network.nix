{ pkgs, config, lib, options, host ? "desktop", ... }:
let
  cfg = config.core.network;
in
{
  options.core.network = {
    enable = lib.mkEnableOption "konfiguracja sieci i NetworkManagera";
  };

  config = lib.mkIf cfg.enable {
    networking = {
      hostName = lib.mkDefault host;
      networkmanager.enable = true;
      enableIPv6 = true;
      dhcpcd.wait = "background";
    };
    systemd.services.NetworkManager-wait-online.enable = false;
    environment.systemPackages = with pkgs; [ networkmanagerapplet ];
  };
}
