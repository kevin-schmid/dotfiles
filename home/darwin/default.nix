{ lib, pkgs, ... }:

{
  imports = [
    ./aerospace.nix
    ./karabiner.nix
    ./sketchybar
  ];

  home.packages = with pkgs; [
    podman
    stackit-cli
  ];

  # Installed via the Homebrew cask: the unsigned nix build can't read its
  # profile when launched from the Dock or Spotlight.
  programs.firefox.package = null;

  home.shellAliases.agent = "cursor-agent";

  programs.bash.bashrcExtra = lib.mkBefore ''
    eval "$(/opt/homebrew/bin/brew shellenv)"
  '';
}
