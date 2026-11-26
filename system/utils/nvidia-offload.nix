{
  pkgs,
  osConfig,
  ...
}: let
  inherit (pkgs) lib;

  nvidiaOffloadEnabled = osConfig.hardware.nvidia.prime.offload.enable or false;

  # Se o offload da NVIDIA estiver habilitado, devolve um wrapper em volta de `pkg`;
  # caso contrário devolve `pkg` intacto.
  #
  # Usa symlinkJoin + makeWrapper em vez de overrideAttrs:
  #   - a derivação original NÃO é alterada, então continua vindo do cache binário
  #     (só o wrapper, que é minúsculo, é construído localmente);
  #   - funciona com pacotes buildFHSEnv / symlinkJoin (steam, lutris, retroarch
  #     com cores, prismlauncher...), que não executam o postInstall.
  withNvidiaOffload = pkg:
    if nvidiaOffloadEnabled
    then
      pkgs.symlinkJoin {
        name = "${lib.getName pkg}-nvidia-offload-${lib.getVersion pkg}";
        paths = [pkg];
        nativeBuildInputs = [pkgs.makeWrapper];

        # Preserva meta (mainProgram, license...) e passthru (ex.: pkg.override, pkg.cores)
        meta = pkg.meta or {};
        passthru = (pkg.passthru or {}) // {unwrapped = pkg;};

        postBuild = ''
          if [ -d "$out/bin" ]; then
            for bin in "$out"/bin/*; do
              name="$(basename "$bin")"
              # Troca o symlink pelo wrapper apontando para o binário original
              rm "$bin"
              makeWrapper "${pkg}/bin/$name" "$out/bin/$name" \
                --set __NV_PRIME_RENDER_OFFLOAD 1 \
                --set __NV_PRIME_RENDER_OFFLOAD_PROVIDER NVIDIA-G0 \
                --set __GLX_VENDOR_LIBRARY_NAME nvidia \
                --set __VK_LAYER_NV_optimus NVIDIA_only
            done
          fi
        '';
      }
    else pkg;
in {
  # Exporta a função para outros módulos via _module.args
  _module.args.withNvidiaOffload = withNvidiaOffload;
}
