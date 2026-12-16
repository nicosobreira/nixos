{pkgs, ...}: {
  imports = [
    ./../utils/clipboard.nix
  ];

  services.xserver.windowManager.awesome. enable = true;

  environment.systemPackages = with pkgs; [
    flameshot

    wireplumber # `wpctl`
    pwvucontrol # Audio mixer
    brightnessctl
  ];

  environment.pathsToLink = ["/share/awesome"];
}
