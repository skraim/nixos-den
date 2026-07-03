{ self, inputs, ... }: {
  flake.nixosModules.hyprland = {pkgs, lib, ...}: {
    programs.hyprland = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.myHyprland;
    };
  };

  perSystem = { pkgs, lib, ... }: {
    packages.myHyprland = inputs.wrapper-modules.lib.wrapPackage (
      { config, lib, wlib, ... }:
      let
        confName = "hyprland.lua";
      in
        {
        options."${confName}" = lib.mkOption {
          type = wlib.types.file config.pkgs;
          default.content = builtins.readFile ./hyprland.lua;
          description = "Hyprland configuration file content.";
        };

        config = {
          pkgs = pkgs;
          package = config.pkgs.hyprland;
          flags."-c" = toString config."${confName}".path;
        };
      }
    );
  };
}
