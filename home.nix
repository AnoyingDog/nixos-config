{ config, pkgs, inputs, catppuccin, assets, ... }:

{
  imports = [
    inputs.zen-browser.homeModules.twilight
    (inputs.import-tree ./home-modules )
      ];

  home = {
    username = "leon";
    stateVersion = "26.05";
    # Root the assets derivation in the Home Manager generation so its store
    # path can't be garbage collected while this config is active.
    packages = [ assets.package ];
    sessionVariables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
      TERMINAL = "kitty";
      SDL_VIDEODRIVER = "wayland";
    };
    pointerCursor = {
      enable = true;
      name = "BreezeX-RosePine-Linux";
      package = pkgs.rose-pine-cursor;
      size = 24;

      x11.enable = true;
      x11.defaultCursor = "BreezeX-RosePine-Linux";
      gtk.enable = true;
    };
  };

  fonts.fontconfig.enable = true;

  xdg.enable = true;

  programs = {

    fastfetch.enable = true;
    gcc.enable = true;

    btop = {
      enable = true;
      settings = {
        vim_keys = true;
      };
    };

    rbw = {
      enable = true;
    };

    nix-index = {
      enable = true;
      enableFishIntegration = true;
    };
    
    zen-browser = {
      enable = true;
      setAsDefaultBrowser = true;
    };
  };

  catppuccin = {
    autoEnable = false;
    enable = true;
    flavor = "mocha";
    accent = "mauve";

    btop.enable = true;
    fish.enable = true;
    yazi.enable = true;
    qt5ct.enable = true;
  };

# Let Home Manager install and manage itself.
# Home Manager is pretty good at managing dotfiles. The primary way to manage
# plain files is through 'home.file'.
# # Building this configuration will create a copy of 'dotfiles/screenrc' in
# # the Nix store. Activating the configuration will then make '~/.screenrc' a
# # symlink to the Nix store copy.
# ".screenrc".source = dotfiles/screenrc;

# # You can also set the file content immediately.
# ".gradle/gradle.properties".text = ''
#   org.gradle.console=verbose
#   org.gradle.daemon.idletimeout=3600000
# '';

# 'home.sessionVariables'. These will be explicitly sourced when using a
# shell provided by Home Manager. If you don't want to manage your shell
# through Home Manager then you have to manually source 'hm-session-vars.sh'
# located at either
#
#  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
#
# or
#
#  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
#
# or
#
#  /etc/profiles/per-user/leon/etc/profile.d/hm-session-vars.sh
#
}
