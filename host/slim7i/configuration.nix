{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../common.nix
  ];

  services.openssh.enable = true;
  services.openssh.openFirewall = true;

  services.tailscale.enable = true;
  networking.firewall.interfaces.tailscale0.allowedTCPPorts = [ 7777 ];

  environment.systemPackages = [
    (pkgs.writeShellScriptBin "terraria-host" ''
      set -eu
      ip=$(tailscale ip -4)
      if [[ -z "$ip" ]] || ! ip -4 addr show dev tailscale0 | grep -Fq "inet $ip/"; then
        echo "Connect Tailscale first with sudo tailscale up." >&2
        exit 1
      fi
      world="$HOME/.local/share/Terraria/Worlds/The_Desperate_Harvest.wld"
      cd "$HOME/.local/share/Steam/steamapps/common/Terraria"
      backup="$HOME/.local/share/Terraria/host-backups"
      mkdir -p "$backup"
      cp "$world" "$backup/Harvest-$(date +%Y%m%d-%H%M%S).wld"
      echo "Join via IP $ip on port 7777. Type exit to save and stop."
      exec steam-run ./TerrariaServer -world "$world" -ip "$ip" -port 7777 -noupnp -maxplayers 8
    '')
  ];
}
