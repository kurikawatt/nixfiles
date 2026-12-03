{
  osConfig,
  pkgs,
  ...
}: let
  inherit (osConfig) me;
in {
  home.stateVersion = "26.05";

  home.file = {
    ".bashrc".source = ../dotfiles/.bashrc;
    "scripts".source = ../scripts;
  };

  xdg = {
    configFile = {
      "swayosd".source = ../dotfiles/swayosd;
      "yazi".source = ../dotfiles/yazi;
      "noctalia".source = ../dotfiles/noctalia;
    };

    userDirs = {
      enable = true;
      createDirectories = true;
      documents = "${me.home}/Documents";
      pictures = "${me.home}/Pictures";
      download = "${me.home}/Downloads";
      extraConfig = {
        SCREENSHOTS = "${me.home}/Screenshots";
      };
    };
  };

  gtk = {
    enable = true;
    theme = {
      name = "Adwaita-dark";
      package = pkgs.gnome-themes-extra;
    };
  };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
    };
  };

  # --- Usefull tools ---
  programs = {
    ssh = {
      enable = true;
    };

    gpg.enable = true;
  };

  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry-curses;
  };

  # --- Services --
  services.udiskie.enable = true;
}
