{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../common.nix
  ];

  services.openssh.enable = true;

  services.tailscale.enable = true;
  networking.firewall.interfaces.tailscale0.allowedTCPPorts = [ 7777 ];

  environment.systemPackages = [
    (pkgs.writeShellScriptBin "terraria-host" (builtins.readFile ../../scripts/terraria-host))
  ];
}
