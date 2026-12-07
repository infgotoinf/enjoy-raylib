{
  description = "A basic flake with a shell";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  inputs.systems.url = "github:nix-systems/default";
  inputs.flake-utils = {
    url = "github:numtide/flake-utils";
    inputs.systems.follows = "systems";
  };

  outputs =
    { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            libGLU
            raylib # For LSP
            raygui

            # X11 dependencies
            libX11
            libX11.dev
            libXcursor
            libXi
            libXinerama
            libXrandr

            # Wayland dependencies
            wayland-scanner
            gtk3
            libxkbcommon
            pkg-config
            pkgconf

            # Web support (uncomment to enable)
            emscripten

            # For raygui package
            pkg-config
            pkgconf

            gcc
            cmake
            gnumake
            ninja
            ccache

            clang-tools # For LSP
            gdb-dashboard # For debug
            pkgsCross.mingwW64.stdenv.cc # To build for Windows on NixOS
          ];

          LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath (with pkgs; [
            libpulseaudio
            wayland
            libxkbcommon
          ]);
        };
      }
    );
}
