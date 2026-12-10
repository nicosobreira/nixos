{
  pkgs,
  withNvidiaOffload,
  ...
}: {
  programs.steam = {
    enable = true;

    package = withNvidiaOffload pkgs.steam;
    extraCompatPackages = [pkgs.proton-ge-bin];

    remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
    dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
    localNetworkGameTransfers.openFirewall = true; # Open ports in the firewall for Steam Local Network Game Transfers
  };

  programs.steam.protontricks.enable = true;

  # Proton needs more memory
  boot.kernel.sysctl = {
    "vm.max_map_count" = 2147483642;
  };
}
