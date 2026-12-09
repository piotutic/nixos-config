{ hostname, ... }:

{
  networking.hostName = hostname;
  networking.networkmanager.enable = true;

  networking.firewall.enable = true;

  # Opens LocalSend's port (53317 TCP/UDP) itself.
  programs.localsend.enable = true;

  # Phinema web UI, for the TV on the home Wi-Fi only.
  networking.firewall.interfaces.wlo1.allowedTCPPorts = [ 8080 ];

  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";

  services.printing.enable = true;
}
