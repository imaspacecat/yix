{ config, pkgs, ... }:

{
  home.packages = [
    (pkgs.writeShellScriptBin "signal-desktop" ''
      exec ${pkgs.appimage-run}/bin/appimage-run "${config.home.homeDirectory}/.local/share/signal/signal-desktop.AppImage" "$@"
    '')
  ];

  xdg.desktopEntries.signal-desktop = {
    name = "Signal";
    exec = "signal-desktop %U";
    icon = "signal-desktop";
    categories = [ "Network" "InstantMessaging" ];
    mimeType = [ "x-scheme-handler/sgnl" "x-scheme-handler/signalcaptcha" ];
    terminal = false;
  };
}
