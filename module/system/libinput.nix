{
  services.libinput = {
    mouse = {
      accelProfile = "flat";
      accelSpeed = "0.8";
    };

    touchpad = {
      accelProfile = "flat";
      accelSpeed = "0.6";

      naturalScrolling = true;
      disableWhileTyping = false;
      additionalOptions = ''
        Option "HorizontalScrolling" "true"
        Option "SendEventsMode" "enabled"
      '';
    };
  };
}
