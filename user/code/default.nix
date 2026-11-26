{ pkgs, ... }: {
  imports = [
    ./languages
    ./git.nix
  ];

  home.packages = with pkgs; [
    # Languages
    clang
    lua
    python314

    # Tools
    ninja
    cmake
    gdb

    # Lsp
    clang-tools
    nil
    statix
    lua-language-server
    bash-language-server
    shellcheck
    pyright
    marksman
    markdownlint-cli2

    # Formatters
    stylua
    black
  ];
}
