{
  lib,
  config,
  ...
}: {
  options.hardware.intelEnable = lib.mkEnableOption "Intel CPU support";
  config = lib.mkIf config.hardware.intelEnable {
    services.thermald.enable = true;
  };
}
