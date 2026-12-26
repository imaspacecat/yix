{ pkgs, ... }:

{
  imports = [
    ../module
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.graceful = true;
  boot.loader.timeout = 5;
  boot.loader.efi.canTouchEfiVariables = true;

  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 16 * 1024;
    }
  ];

  networking.networkmanager.enable = true;
  hardware.bluetooth.enable = true;
  security.rtkit.enable = true;
  services.printing.enable = true;
  services.ipp-usb.enable = true;

  time.timeZone = "America/Chicago";

  services.xserver.enable = true;
  services.xserver.windowManager.i3.enable = true;
  services.xserver.windowManager.i3.extraPackages = [ ];
  services.xserver.xkb = {
    layout = "us,il";
    options = "grp:alt_shift_toggle";
  };

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nix.settings.extra-substituters = [
    "https://cache.numtide.com"
  ];

  nix.settings.extra-trusted-public-keys = [
    "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
  ];

  fonts.packages = with pkgs; [
    (google-fonts.override { fonts = [ "Creepster" ]; })
    jetbrains-mono
    nerd-fonts.jetbrains-mono
  ];

  environment.systemPackages = with pkgs; [
    vim
    wget
    unzip
    pavucontrol
    bluetui
  ];

  services.envfs.enable = true;

  xdg.mime.defaultApplications = {
    "text/html" = "zen-beta.desktop";
    "x-scheme-handler/http" = "zen-beta.desktop";
    "x-scheme-handler/https" = "zen-beta.desktop";
    "x-scheme-handler/about" = "zen-beta.desktop";
    "x-scheme-handler/unknown" = "zen-beta.desktop";
  };

  system.stateVersion = "26.05";
}
