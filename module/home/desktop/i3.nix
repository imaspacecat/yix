{ pkgs, lib, ... }:

let
  mod = "Mod4";
  wallpaper = "/home/spacecat/Downloads/totoro.jpeg";

  script = name: runtimeInputs: runtimeEnv: pkgs.writeShellApplication {
    inherit name runtimeInputs runtimeEnv;
    text = builtins.readFile (../../../scripts + "/${name}");
  };
  focusedTitle = with pkgs; script "i3-focused-title" [ i3 jq util-linux ] { };
  workspace = with pkgs; script "i3-workspace" [ i3 jq ] { };
  lockScreen = with pkgs; script "lock-screen" [
    coreutils imagemagick xdpyinfo gawk i3 jq i3lock
  ] { WALLPAPER = wallpaper; };
  sessionMenu = with pkgs; script "session-menu" [ rofi i3 systemd lockScreen ] { };

  inactiveColors = {
    border = "#444444";
    background = "#222222";
    text = "#ffffff";
    indicator = "#222222";
    childBorder = "#444444";
  };
in
{
  systemd.user.services.monitor-layout.Service.Environment = [ "WALLPAPER=${wallpaper}" ];

  xsession.windowManager.i3 = {
    enable = true;
    config = {
      terminal = "alacritty";
      modifier = mod;

      gaps = {
        inner = 8;
        outer = 2;
      };

      fonts = {
        names = [ "JetBrainsMono Nerd Font" ];
        size = 10.0;
      };

      colors = {
        background = "#222222";
        focused = {
          border = "#444444";
          background = "#ffffff";
          text = "#222222";
          indicator = "#ffffff";
          childBorder = "#444444";
        };
        focusedInactive = inactiveColors;
        unfocused = inactiveColors;
        urgent = {
          border = "#ffffff";
          background = "#444444";
          text = "#ffffff";
          indicator = "#ffffff";
          childBorder = "#ffffff";
        };
        placeholder = inactiveColors;
      };

      startup = [{
        command = "${focusedTitle}/bin/i3-focused-title";
        always = true;
        notification = false;
      }];

      keybindings = lib.mkOptionDefault {
        "${mod}+t" = "exec alacritty";
        "${mod}+c" = "exec urxvt -name yazi -e yazi";
        "${mod}+d" = "exec rofi -show drun";
        "${mod}+Shift+d" = "exec ${pkgs.rofimoji}/bin/rofimoji --action copy --selector-args='-matching normal'";
        "${mod}+Shift+f" = "exec rofi -show window";
        "${mod}+b" = "exec ${pkgs.rxvt-unicode}/bin/urxvt -name bluetooth -title Bluetooth -geometry 90x26 -e ${pkgs.bluetui}/bin/bluetui";
        "${mod}+Escape" = "exec ${sessionMenu}/bin/session-menu";
        "${mod}+q" = "kill";

        "${mod}+h" = "focus left";
        "${mod}+j" = "focus down";
        "${mod}+k" = "focus up";
        "${mod}+l" = "focus right";

        "${mod}+Shift+h" = "move left";
        "${mod}+Shift+j" = "move down";
        "${mod}+Shift+k" = "move up";
        "${mod}+Shift+l" = "move right";

        "${mod}+x" = "split h";
        "${mod}+z" = "split v";

        "${mod}+Shift+e" = "exit";

        "${mod}+Shift+s" = "exec screenshot";
        "Ctrl+${mod}+Shift+s" = "exec screenshot --full";

        "Ctrl+${mod}+Left" = "workspace prev";
        "Ctrl+${mod}+Right" = "workspace next";

        "Ctrl+Shift+${mod}+Left" = "exec ${workspace}/bin/i3-workspace previous --move";
        "Ctrl+Shift+${mod}+Right" = "exec ${workspace}/bin/i3-workspace next --move";

        "${mod}+Shift+plus" = "exec ${workspace}/bin/i3-workspace new --move";

        "${mod}+plus" = "exec ${workspace}/bin/i3-workspace new";

        "XF86MonBrightnessUp" = "exec brightnessctl set 5%+";
        "XF86MonBrightnessDown" = "exec brightnessctl set 5%-";

        "XF86AudioRaiseVolume" = "exec ${pkgs.pulseaudio}/bin/pactl set-sink-volume @DEFAULT_SINK@ +5%";
        "XF86AudioLowerVolume" = "exec ${pkgs.pulseaudio}/bin/pactl set-sink-volume @DEFAULT_SINK@ -5%";
        "XF86AudioMute" = "exec ${pkgs.pulseaudio}/bin/pactl set-sink-mute @DEFAULT_SINK@ toggle";
        "XF86AudioMicMute" = "exec ${pkgs.pulseaudio}/bin/pactl set-source-mute @DEFAULT_SOURCE@ toggle";
      };

      bars = [ ];
    };

    extraConfig = ''
      client.focused_tab_title #444444 #c4c4c4 #222222
      for_window [class="discord"] move scratchpad; scratchpad show
      for_window [class="URxvt" instance="yazi"] floating enable
      for_window [class="URxvt" instance="bluetooth"] floating enable, move position center
    '';
  };
}
