{
  pkgs,
  userSettings,
  ...
}: {
  imports = [
    # ./wm/sway.nix
    ./wm/hyperland.nix
  ];

  # Required for Wayland
  security.polkit.enable = true;

  # Required for screen sharing, file pickers, etc.
  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [pkgs.xdg-desktop-portal-gtk];
  };

  # virtualisation.waydroid.enable = true;
}
