{ ... }:

{
  imports = [
    ../../modules/system/common
    ../../modules/system/optional/gui
    ../../modules/system/optional/mullvad.nix
    ../../modules/system/optional/tailscale.nix
    ../../modules/system/optional/ssh.nix
    ../../modules/system/optional/plymouth.nix
    ../../modules/system/optional/auto-commit.nix
    ../../modules/system/optional/portable.nix
    ../../modules/system/optional/power-management.nix
    ../../modules/system/optional/docker.nix
    ../../modules/system/optional/system-health.nix
    ../../modules/system/optional/iphone.nix
    ../../modules/system/optional/gaming.nix
  ];

  pio.portable.lidAction = "ignore";
}
