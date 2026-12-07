{ inputs, ... }:
{
  flake.modules.nixos.plasma-desktop = {
    imports = with inputs.self.modules.nixos; [ system-desktop ];

    # Settings for kde
    services.desktopManager.plasma6.enable = true;
    services.displayManager.sddm.enable = true;

    # Enable the X11 windowing system.
    services.xserver.enable = true;

    programs.kde-pim.enable = false;

  };
}
