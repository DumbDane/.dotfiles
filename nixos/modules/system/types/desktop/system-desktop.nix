{ inputs, ... }:
{
  flake.modules.nixos.system-desktop = {
    imports = with inputs.self.modules.nixos; [
      audio
      browser
      gaming
      obs
      office
      system-cli
      systemd-boot
      vibes
    ];

    # Configure keymap in X11
    services.xserver.xkb = {
      layout = "dk";
      variant = "nodeadkeys";
    };
  };

  flake.modules.darwin.system-desktop = {
    imports = with inputs.self.modules.darwin; [
      browser
      office
      system-cli
      vibes
    ];
  };
}
