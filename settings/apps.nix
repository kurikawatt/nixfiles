{lib, ...}: let
  inherit (lib) mkEnableOption;
in {
  options.me.apps = {
    retro.retroarch = {
      enable = mkEnableOption "";
    };
  };
}
