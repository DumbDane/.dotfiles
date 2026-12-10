{ self, inputs, ... }: {
  flake.modules.nixos.noctalia =
    { pkgs, config, ... }:
    {
      imports = with self.modules.nixos; [ secrets ];
      sops.secrets.proton-personal-calendar-url = { };
      sops.secrets.proton-other-calendar-url = { };

      sops.templates."noctalia-calendar.toml" = {
        owner = "robert";
        mode = "0400";
        content = ''
          [calendar]
          enabled = true
            [calendar.account.personal]
            server_url = "${config.sops.placeholder.proton-personal-calendar-url}"
            [calendar.account.other]
            server_url = "${config.sops.placeholder.proton-other-calendar-url}"
        '';
      };

      services.displayManager.noctalia-greeter = {
        enable = true;
        passwordlessSyncUsers = [ "robert" ];
        settings = {
          user.default = "robert";
          clock.enabled = true;
          output.name = "ASUSTek COMPUTER INC ROG XG27AQ M3LMQS370950";
          cursor.size = 24;
        };
        cursorTheme = {
          package = pkgs.bibata-cursors;
          name = "Bibata-Modern-Ice";
        };
      };
    };

  perSystem =
    { system, ... }:
    let
      pkgs = inputs.nixpkgs-unstable.legacyPackages.${system};
    in
    {

      packages.myNoctalia = inputs.wrapper-modules.wrappers.noctalia.wrap {
        inherit pkgs;
        settings = (fromTOML (builtins.readFile ./noctalia.toml)) // {
          include.files = [ "/run/secrets/rendered/noctalia-calendar.toml" ];
        };
      };
    };
}
