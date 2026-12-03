{
  pkgs,
  config,
  lib,
  ...
}:
lib.mkIf config.me.host.thatComputerIsForSchool {
  environment.systemPackages = [
    # required to use the nix-ide ext.
    pkgs.nil
    pkgs.alejandra
    pkgs.deadnix
    pkgs.statix

    (pkgs.vscode-with-extensions.override {
      vscode = pkgs.vscodium;
      vscodeExtensions = with pkgs.vscode-extensions;
        [
          # Nix specific
          jnoortheen.nix-ide
          arrterian.nix-env-selector

          # Theming
          enkia.tokyo-night
          pkief.material-icon-theme

          usernamehw.errorlens
          ms-python.python
          myriad-dreamin.tinymist
          redhat.java
          esbenp.prettier-vscode
        ]
        # To add ext. from marketplace
        ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [];
    })
  ];
}
