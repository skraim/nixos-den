{ self, inputs, ... }: {
  flake.wrappersModules.kitty = { config, lib, ... }: {
    config = {
      settings = {
        font_family = "MesloLGL Nerd Font";
        font_size = 12;
        shell_integration = "no-rc";
        auto_reload_config = -1;
        cursor_trail = 1;
        enable_audio_bell = false;
        scrollback_lines = 5000;
        tab_bar_style = "powerline";
        tab_powerline_style = "slanted";
        window_margin_width = "5 10";
        cursor = "#31748f";
        include = "~/.config/kitty/background-color.conf";
      };
      keybindings = {

        "kitty_mod+a" = "scroll_line_up";
        "kitty_mod+comma" = "scroll_line_up";
        "kitty_mod+h" = "scroll_line_down";
        "kitty_mod+p" = "scroll_line_down";
      };
      themeFile = "rose-pine";
    };
  };

  perSystem = {pkgs, ...}: {
    packages.kitty = inputs.wrapper-modules.wrappers.kitty.wrap {
      inherit pkgs;
      imports = [self.wrappersModules.kitty];
    };
  };
}
