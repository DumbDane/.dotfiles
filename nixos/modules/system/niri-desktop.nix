{ self, inputs, ... }: {
  flake.modules.nixos.niri-desktop = { pkgs, ... }: {
    imports = with inputs.self.modules.nixos; [ system-desktop ];

    programs.niri = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.myNiri;
    };
    services.displayManager.noctalia-greeter.enable = true;
    services.displayManager.noctalia-greeter.settings.user.default = "robert";
    services.gvfs.enable = true;
  };

  perSystem =
    {
      self',
      system,
      lib,
      ...
    }:
    let
      pkgs = inputs.nixpkgs-unstable.legacyPackages.${system};
    in
    {
      packages.myNiri = inputs.wrapper-modules.wrappers.niri.wrap {
        inherit pkgs;
        settings = {

          spawn-at-startup = [
            (lib.getExe self'.packages.myNoctalia)

            # Mirror ROG to JetKVM
            [
              (lib.getExe pkgs.wl-mirror)
              "DP-1"
            ]
          ];

          xwayland-satellite.path = lib.getExe pkgs.xwayland-satellite;

          input.keyboard.numlock = _: { };

          layout = {
            focus-ring.width = 2;
            gaps = 2;
          };

          screenshot-path = "~/Pictures/Screenshots/Screenshot_%Y%m%d_%H%M%S.png";

          window-rules = [
            # Open Zen picture-in-picture as floating
            {
              matches = [
                {
                  app-id = "^zen-beta$";
                  title = "^Picture-in-Picture$";
                }
              ];
              open-floating = true;
            }
            # Window styling
            {
              draw-border-with-background = false;
              geometry-corner-radius = 12;
              clip-to-geometry = true;
            }
            # Move wl-mirror to jetkvm always
            {
              matches = [ { app-id = "^at\.yrlf\.wl_mirror$"; } ];
              open-on-output = "HDMI-A-1";
              open-fullscreen = true;
              open-focused = false;
            }
          ];

          # Persistent workspaces
          workspaces = {
            main.open-on-output = "ASUSTek COMPUTER INC ROG XG27AQ M3LMQS370950";
            offhand.open-on-output = "ASUSTek COMPUTER INC ROG XG27AQ M3LMQS370950";
          };

          outputs = {
            "ASUSTek COMPUTER INC ROG XG27AQ M3LMQS370950" = {
              mode = "2560x1440@144.006";
              scale = 1;
              focus-at-startup = _: { };
              position = _: {
                props = {
                  x = 0;
                  y = 0;
                };
              };
            };

            "Philips Consumer Electronics Company Philips FTV 0x01010101" = {
              mode = "1920x1080@60.000";
              scale = 1;
              position = _: {
                props = {
                  x = 2560;
                  y = 0;
                };
              };
            };

            "PNP(UGD) Artisr15.6Pro 20200316" = {
              mode = "1920x1080@60.042";
              scale = 1;
              position = _: {
                props = {
                  x = 2560;
                  y = 1080;
                };
              };
            };

            "JET POWER TECHNOLOGY CO., LTD. JetKVM v1 0xC0FFEE01" = {
              mode = "1920x1080@60.000";
              scale = 1;
              position = _: {
                props = {
                  x = -10000;
                  y = 0;
                };
              };
            };
          };

          binds = {
            "Mod+Shift+Plus".show-hotkey-overlay = _: { };
            "Mod+Shift+Alt+E".quit = _: { };
            "Print" = _: {
              props.hotkey-overlay-title = "Take a Screenshot";
              content.spawn-sh = "${lib.getExe self'.packages.myNoctalia} msg screenshot-region";
            };
            # next release sadge
            # "Mod+Escape".release.toggle-overview = _: { };
            "Mod+Space".toggle-overview = _: { };
            "Mod+Escape" = _: {
              props.hotkey-overlay-title = "Lock screen";
              content.spawn-sh = "${lib.getExe self'.packages.myNoctalia} msg session lock";
            };
            "Mod+Q" = _: {
              props.hotkey-overlay-title = "Close Window";
              props.repeat = false;
              content.close-window = _: { };
            };
            "Alt+F4" = _: {
              props.repeat = false;
              content.close-window = _: { };
            };
            # Floating windows
            "Mod+V".toggle-window-floating = _: { };
            "Mod+Shift+V".switch-focus-between-floating-and-tiling = _: { };
            # Tabbed columns
            "Mod+W".toggle-column-tabbed-display = _: { };

            # spawn-sh is supposedly slower but idgaf it reads cleaner
            "Alt+Space" = _: {
              props.hotkey-overlay-title = "Open app launcher";
              content.spawn-sh = "${lib.getExe self'.packages.myNoctalia} msg panel-toggle launcher";
            };
            "Mod+T" = _: {
              props.hotkey-overlay-title = "Spawn Ghostty";
              content.spawn-sh = "${lib.getExe pkgs.ghostty}";
            };
            "Mod+B" = _: {
              props.hotkey-overlay-title = "Spawn Zen";
              content.spawn-sh = "${lib.getExe
                inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
              }";
            };
            # "Mod+S" = _: {
            #   props.hotkey-overlay-title = "Spawn Steam";
            #   content.spawn-sh = "steam";
            # };
            # "Mod+E" = _: {
            #   props.hotkey-overlay-title = "Spawn Heroic";
            #   content.spawn-sh = "heroic";
            # };
            "Mod+D" = _: {
              props.hotkey-overlay-title = "Open file manager";
              content.spawn-sh = "${lib.getExe
                inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
              }";
            };
            # "Mod+O" = _: {
            #   props.hotkey-overlay-title = "Open Obsidian";
            #   content.spawn-sh = "obsidian";
            # };
            # "Mod+G" = _: {
            #   props.hotkey-overlay-title = "Open Discord";
            #   content.spawn-sh = "${lib.getExe pkgs.discord}";
            # };

            # Rearrange
            "Mod+Shift+Up".move-window-up-or-to-workspace-up = _: { };
            "Mod+Shift+K".move-window-up-or-to-workspace-up = _: { };
            "Mod+Ctrl+Up".move-column-to-workspace-up = _: { };
            "Mod+Ctrl+K".move-column-to-workspace-up = _: { };
            "Mod+Shift+Down".move-window-down-or-to-workspace-down = _: { };
            "Mod+Shift+J".move-window-down-or-to-workspace-down = _: { };
            "Mod+Ctrl+Down".move-column-to-workspace-down = _: { };
            "Mod+Ctrl+J".move-column-to-workspace-down = _: { };
            "Mod+Ctrl+Left".move-column-left = _: { };
            "Mod+Ctrl+H".move-column-left = _: { };
            "Mod+Ctrl+Home".move-column-to-first = _: { };
            "Mod+Ctrl+Right".move-column-right = _: { };
            "Mod+Ctrl+L".move-column-right = _: { };
            "Mod+Ctrl+End".move-column-to-last = _: { };
            "Mod+Ctrl+1".move-column-to-workspace = "main";
            "Mod+Ctrl+2".move-column-to-workspace = "offhand";
            "Mod+Ctrl+3".move-column-to-workspace = 3;
            "Mod+Shift+Left".consume-or-expel-window-left = _: { };
            "Mod+Shift+H".consume-or-expel-window-left = _: { };
            "Mod+Shift+Right".consume-or-expel-window-right = _: { };
            "Mod+Shift+L".consume-or-expel-window-right = _: { };

            # Move windows between monitors
            "Mod+Alt+Left".move-window-to-monitor-left = _: { };
            "Mod+Alt+Down".move-window-to-monitor-down = _: { };
            "Mod+Alt+Up".move-window-to-monitor-up = _: { };
            "Mod+Alt+Right".move-window-to-monitor-right = _: { };

            # Resizing
            "Mod+F".maximize-column = _: { };
            "Mod+Shift+F".fullscreen-window = _: { };
            "Mod+Ctrl+F".expand-column-to-available-width = _: { };
            "Mod+M".maximize-window-to-edges = _: { };
            ## Cycle preset column widths
            "Mod+R".switch-preset-column-width = _: { };
            "Mod+Shift+R".switch-preset-column-width-back = _: { };

            # Navigation
            "Mod+Page_Up".focus-workspace-up = _: { };
            "Mod+Page_Down".focus-workspace-down = _: { };
            "Mod+H".focus-column-left = _: { };
            "Mod+Left".focus-column-left = _: { };
            "Mod+J".focus-window-or-workspace-down = _: { };
            "Mod+Down".focus-window-or-workspace-down = _: { };
            "Mod+K".focus-window-or-workspace-up = _: { };
            "Mod+Up".focus-window-or-workspace-up = _: { };
            "Mod+L".focus-column-right = _: { };
            "Mod+Right".focus-column-right = _: { };
            "Mod+Home".focus-column-first = _: { };
            "Mod+End".focus-column-last = _: { };
            "Mod+1".focus-workspace = "main";
            "Mod+2".focus-workspace = "offhand";
            "Mod+3".focus-workspace = 3;
            "Mod+Tab".focus-workspace-previous = _: { };
            "Mod+C".center-column = _: { };
            "Mod+Ctrl+C".center-visible-columns = _: { };

            # Navigate between monitors
            "Mod+Alt+H".focus-monitor-left = _: { };
            "Mod+Alt+J".focus-monitor-down = _: { };
            "Mod+Alt+K".focus-monitor-up = _: { };
            "Mod+Alt+L".focus-monitor-right = _: { };

            # Dynamic screencast target
            "Super+Alt+M".set-dynamic-cast-monitor = _: { };
            "Super+Alt+W".set-dynamic-cast-window = _: { };
            "Super+Alt+C".clear-dynamic-cast-target = _: { };

            # Mouse controls
            # Rearrange
            "Mod+Ctrl+WheelScrollDown".move-window-down = _: { };
            "Mod+Ctrl+WheelScrollUp".move-window-up = _: { };
            "Mod+Ctrl+Shift+WheelScrollDown".move-column-right = _: { };
            "Mod+Ctrl+Shift+WheelScrollUp".move-column-left = _: { };

            # Navigation
            "Mod+WheelScrollDown" = _: {
              props.cooldown-ms = 150;
              content.focus-workspace-down = _: { };
            };
            "Mod+WheelScrollUp" = _: {
              props.cooldown-ms = 150;
              content.focus-workspace-up = _: { };
            };
            # Scroll between columns
            "Mod+Shift+WheelScrollDown".focus-column-right = _: { };
            "Mod+Shift+WheelScrollUp".focus-column-left = _: { };

            # Audio Controls
            XF86AudioRaiseVolume = _: {
              props.allow-when-locked = true;
              content.spawn-sh = "${lib.getExe self'.packages.myNoctalia} msg volume-up";
            };

            XF86AudioLowerVolume = _: {
              props.allow-when-locked = true;
              content.spawn-sh = "${lib.getExe self'.packages.myNoctalia} msg volume-down";
            };

            XF86AudioMute = _: {
              props.allow-when-locked = true;
              content.spawn-sh = "${lib.getExe self'.packages.myNoctalia} msg volume-mute";
            };

            XF86AudioMicMute = _: {
              props.allow-when-locked = true;
              content.spawn-sh = "${lib.getExe self'.packages.myNoctalia} msg mic-mute";
            };

            XF86AudioPlay = _: {
              props.allow-when-locked = true;
              content.spawn-sh = "${lib.getExe self'.packages.myNoctalia} msg media toggle";
            };

            XF86AudioNext = _: {
              props.allow-when-locked = true;
              content.spawn-sh = "${lib.getExe self'.packages.myNoctalia} msg media next";
            };

            XF86AudioPrev = _: {
              props.allow-when-locked = true;
              content.spawn-sh = "${lib.getExe self'.packages.myNoctalia} msg media previous";
            };

            # Keyboard shortcut inhibition escape hatch
            "Mod+Ctrl+Escape" = _: {
              props.allow-inhibiting = false;
              content.toggle-keyboard-shortcuts-inhibit = _: { };
            };

            # Useful for screencasting fullscreen presentations without occupying the entire monitor.
            "Mod+Alt+F".toggle-windowed-fullscreen = _: { };
          };
        };
        extraSettings = [
          {
            include = [
              { optional = true; }
              "~/.config/niri/noctalia.kdl"
            ];
          }
        ];
      };
    };
}
