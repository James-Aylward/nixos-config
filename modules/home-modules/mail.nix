_: {
  flake.homeModules.mail = {pkgs, ...}: let
    # neomutt's OAuth2 token helper, run with python3 straight from the store
    # so python never lands on PATH.
    mutt-oauth2 = pkgs.writeShellScriptBin "mutt_oauth2" ''
      exec ${pkgs.python3}/bin/python3 ${pkgs.neomutt}/share/neomutt/oauth2/mutt_oauth2.py "$@"
    '';
  in {
    home.packages = [
      pkgs.neomutt
      mutt-oauth2
    ];

    # Encrypts the OAuth2 token file
    programs.gpg.enable = true;
    services.gpg-agent = {
      enable = true;
      pinentry.package = pkgs.pinentry-curses;
    };
  };
}
