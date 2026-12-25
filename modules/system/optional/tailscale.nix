{ ... }:

{
  # Log in once after the first switch with `sudo tailscale up`. No auth key
  # here: the node key lives in /var/lib/tailscale, never in the store.
  services.tailscale = {
    enable = true;
    # UDP 41641 for direct (non-relayed) connections.
    openFirewall = true;
  };
}
