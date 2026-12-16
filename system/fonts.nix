{pkgs, ...}: {
  fonts = {
    enableDefaultPackages = true;

    packages = with pkgs; [
      nerd-fonts.terminess-ttf
      nerd-fonts.caskaydia-cove
      nerd-fonts.iosevka
      nerd-fonts.iosevka-term
    ];

    fontconfig = {
      enable = true;
      cache32Bit = true;
      subpixel.rgba = "rgb";
    };

    fontDir.enable = true;
  };
}
