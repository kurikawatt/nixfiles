{
  description = "NixOS Kurikawa's Configuration";

  outputs = { self, ... }@args:
    let
      inputs = (import ./.tack) { overrides = args.tackOverrides or {}; };

      mkHost =
        name:
        inputs.nixpkgs.lib.nixosSystem rec {
          specialArgs = {
            inherit inputs;
          };
          modules = [
            inputs.sops-nix.nixosModules.sops
            inputs.disko.nixosModules.disko
            inputs.noctalia-greeter.nixosModules.default
            inputs.home-manager.nixosModules.home-manager

            ./wrappers/mango.nix

            ./hosts/${name}/configuration.nix
            ./configuration.nix
            {
              networking.hostName = name;

              home-manager = {
                extraSpecialArgs = specialArgs;
              };

              nixpkgs.config.allowUnfree = true;
            }
          ];
        };
    in
    {
      nixosConfigurations =
        (inputs.nixpkgs.lib.genAttrs [
          "aigis"
          "euphausia"
          "queen"
          #"fuuka"
          "metis"
          "chord"
          #"violet"
        ]
          mkHost)
        //
        {
          iso = inputs.nixpkgs.lib.nixosSystem {
            specialArgs = {
              inherit inputs;
            };
            modules = [
              inputs.disko.nixosModules.disko
              ./iso.nix
            ];
          };
        };
    };
}
