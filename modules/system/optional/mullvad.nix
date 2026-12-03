{ config, lib, ... }:

{
  services.mullvad-vpn.enable = true;
  # `pkgs.mullvad-vpn` is now GUI-only; the daemon lives in `pkgs.mullvad`,
  # which is the default for `services.mullvad-vpn.package`.
  services.mullvad-vpn.gui.enable = true;

  networking.wireguard.enable = true;
  networking.firewall.enable = true;

  # While connected, Mullvad's firewall drops DNS to any server except its own
  # in-tunnel resolver. Rootless Docker otherwise copies whatever the host had
  # when the daemon started (often systemd-resolved's public fallbacks at boot),
  # so containers lose name resolution. Lockdown mode is on, so the tunnel is the
  # only path out anyway.
  virtualisation.docker.rootless.daemon.settings = lib.mkIf config.virtualisation.docker.rootless.enable {
    dns = [ "10.64.0.1" ];
  };
}
