{ self, inputs, ... }: {
  flake.wrappersModules.btop = { config, lib, ... }: {
    config = {
      settings = {
        color_theme = "TTY";
        theme_background = false;
      };
    };
  };

  perSystem = {pkgs, ...}: {
    packages.btop = inputs.wrapper-modules.wrappers.btop.wrap {
      inherit pkgs;
      imports = [self.wrappersModules.btop];
    };
  };
}
