{ pkgs, ... }:

{
  imports = [
    ./sway.nix
    ./waybar.nix
  ];

  home.packages = with pkgs; [
    ghostty
    gcc
    pavucontrol
    thunar
  ];

  services.mako = {
    enable = true;
    settings = {
      font = "Cousine Nerd Font 12";
      background-color = "#000000F0";
      text-color = "#FFFFFF";
      border-color = "#E1786E";
      border-size = 1;
      border-radius = 10;
      default-timeout = 5000;
    };
  };
  home.sessionVariables.MOZ_ENABLE_WAYLAND = "1";

  programs.fuzzel = {
    enable = true;
    settings = {
      main.font = "Cousine Nerd Font:size=14";
      colors = {
        background = "000000f0";
        text = "ffffffff";
        prompt = "ffffffff";
        placeholder = "ffffff80";
        input = "ffffffff";
        match = "e1786eff";
        selection = "e1786e40";
        "selection-text" = "ffffffff";
        "selection-match" = "e1786eff";
        counter = "ea9d34ff";
        border = "e1786eff";
      };
      border = {
        radius = 10;
        width = 1;
      };
      "key-bindings" = {
        cancel = "Escape Control+g Control+c Control+bracketleft Mod4+q";
      };
    };
  };

  programs.firefox = {
    configPath = ".mozilla/firefox";
    languagePacks = [ "en-US" ];
    profiles.default.search = {
      force = true;
      default = "ecosia";
      privateDefault = "ecosia";
    };
  };

  home.pointerCursor = {
    enable = true;
    package = pkgs.phinger-cursors;
    name = "phinger-cursors-light";
    size = 24;
    dotIcons.enable = true;
    gtk.enable = true;
    sway.enable = true;
    x11.enable = true;
  };
}
