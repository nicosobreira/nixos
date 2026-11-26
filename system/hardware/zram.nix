{...}: {
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50; # ajuste conforme RAM disponível
    priority = 100; # prioridade mais alta que o swap em disco
  };

  boot.kernel.sysctl = {
    "vm.swappiness" = 150; # com zram, valores >100 fazem sentido (kernel ≥ 5.8)
    "vm.page-cluster" = 0; # zram não ganha nada lendo páginas em bloco
  };
}
