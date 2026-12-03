{config, ...}: let
  inherit (config.me.host) autoUpgrade;
in {
  system.autoUpgrade = {
    inherit (autoUpgrade) enable;
    dates = autoUpgrade.time;
    allowReboot = true;
    rebootWindow = {
      lower = autoUpgrade.rebootWindow.begin;
      upper = autoUpgrade.rebootWindow.end;
    };
    runGarbageCollection = true;
  };
}
