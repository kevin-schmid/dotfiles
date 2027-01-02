{ lib, pkgs, ... }:

{
  home.packages = [
    (pkgs.writeShellApplication {
      name = "cb";
      text = builtins.readFile ./cb;
    })
  ] ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
    (pkgs.writeShellApplication {
      name = "super-q";
      text = builtins.readFile ./super-q;
      runtimeInputs = with pkgs; [
        coreutils
        fuzzel
        sway
        systemd
        yq
      ];
    })
  ];
}
