{
  description = "NixOS Kurikawa's Configuration";

  outputs = args: let
    inputs = (import ./.tack) { overrides = args.tackOverrides or {}; };

    mkHost = name:
      inputs.nixpkgs.lib.nixosSystem {
        specialArgs = {
          inherit inputs;
        };
        modules = [
          inputs.sops-nix.nixosModules.sops
          inputs.disko.nixosModules.disko
          inputs.noctalia-greeter.nixosModules.default
          inputs.hjem.nixosModules.default
          inputs.luciole.nixosModules.default

          ./wrappers/mango.nix

          ./hosts/${name}/configuration.nix
          ./configuration.nix
          {
            networking.hostName = name;

            nixpkgs.config.allowUnfree = true;
          }
        ];
      };
  in {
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
      // {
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
