{ pkgs, ... }:

{
  home.packages = [ pkgs.bat ];

  programs.fzf = {
    enable = true;
    historyWidgetOptions = [
      "--preview-window=hidden"
    ];
  };
}
