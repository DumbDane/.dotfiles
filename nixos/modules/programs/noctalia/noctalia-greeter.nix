{
  flake.modules.nixos.noctalia-greeter = { pkgs, ... }: {
    services.displayManager.defaultSession = null;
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
}
