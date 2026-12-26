{ config, lib, pkgs, ... }:

let
  inherit (config.programs.alacritty.settings.colors) normal bright;
  colors = [ "black" "red" "green" "yellow" "blue" "magenta" "cyan" "white" ];
  palette = lib.attrVals colors normal ++ lib.attrVals colors bright;
in
{
  home.packages = [ pkgs.rxvt-unicode ];

  xresources.properties = {
    "URxvt.font" = "xft:JetBrainsMono Nerd Font Mono:size=12:antialias=true";
    "URxvt.boldFont" = "xft:JetBrainsMono Nerd Font Mono:bold:size=12:antialias=true";
    "URxvt.depth" = 32;
    "URxvt.background" = "#101014";
    "URxvt.foreground" = "#d8d8de";
    "URxvt.cursorColor" = "#d8d8de";
    "URxvt.cursorColor2" = "#101014";
    "URxvt.highlightColor" = "#303039";
    "URxvt.highlightTextColor" = "#d8d8de";
    "URxvt.saveLines" = 10000;
    "URxvt.scrollBar" = false;
    "URxvt.cursorBlink" = true;
  } // builtins.listToAttrs (lib.imap0 (i: lib.nameValuePair "URxvt.color${toString i}") palette);
}
