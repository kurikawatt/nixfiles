{
  config,
  lib,
  pkgs,
  ...
}:
lib.mkIf config.me.apps.retro.retroarch.enable {

  environment.systemPackages = [
    (pkgs.retroarch.withCores (cores: [
      cores.mgba # GBA
      cores.melonds # DS
      cores.desmume # DS, but may work
      cores.pcsx2 # PS2
      cores.dolphin # Wii & GameCube
    ]))
  ];

}
