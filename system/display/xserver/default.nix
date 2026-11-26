{...}: {
  imports = [
    ./wm/awesome.nix
  ];

  services.xserver = {
    enable = true;

    displayManager = {
      lightdm.enable = true;
    };
  };
}
