{
  pkgs,
  config,
  lib,
  ...
}: {
  config = lib.mkMerge [
    {
      users.mutableUsers = false;

      sops.secrets."${config.me.user}/password".neededForUsers = true;

      users.users."${config.me.user}" = {
        uid = config.me.uid;
        isNormalUser = true;
        extraGroups = [
          "wheel"
          "networkmanager"
          "tss"
        ];
        shell = pkgs.bash;
        home = config.me.home;
        hashedPasswordFile = config.sops.secrets."${config.me.user}/password".path;
        openssh.authorizedKeys.keys = config.me.authorizedSSHKeys;
      };

      hjem.users."${config.me.user}" = {
        enable = true;

        xdg.config.files = {
          "yazi".source = ../dotfiles/yazi;
          "noctalia".source = ../dotfiles/noctalia;
          "user-dirs.dirs".text = ''
            XDG_DESKTOP_DIR=${config.me.home}/Desktop
            XDG_DOCUMENTS_DIR=${config.me.home}/Documents
            XDG_DOWNLOAD_DIR=${config.me.home}/Downloads
            XDG_PICTURES_DIR=${config.me.home}/Pictures
          '';
        };

        files = {
          ".bashrc".source = ../dotfiles/.bashrc;

          ".config/git/config".text = ''
            [user]
              name = François \"Kurikawa\" Odin
              email = francois@kurikawa.fr
              signingKey = "B82830341F5577C0"

            [gpg]
              format = openpgp

            [gpg "openpgp"]
              program = ${pkgs.gnupg}/bin/gpg

            [tag]
              gpgSing = true

            [init]
              defaultBranch = main

            [code]
              editor = nvim

            [alias]
              cm = commit
              st = status
              d = diff
          '';
        };
      };
    }

    (lib.mkIf config.me.enableHomeManager {
      # Home manager
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        users."${config.me.user}" = ./home.nix;
      };
    })
  ];
}
