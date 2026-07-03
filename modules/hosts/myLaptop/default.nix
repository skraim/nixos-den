{ self, inputs, ... }: {
  flake.nixosConfigurations.myLaptop = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = {
      inherit inputs self;
    };
    modules = [
      inputs.nix-index-database.nixosModules.default
      self.nixosModules.myLaptopConfiguration
    ];
  };
}
