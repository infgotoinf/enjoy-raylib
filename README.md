
---

NOTICE:

This repo provides an awesome base structure to start develop a game of any size in raylib:
- `assets/` - for game assets, aka sounds, sprites, etc.
- `assets-src/` - project files for game assets, like .kra for krita for example
- `resources/` - files that are needed only during build and aren't used in game, like icons, .rc files, minshell.html
- `src/` - code of the game
- `src/include/` - for header files
- `CMakeLists.txt` - script to perform a flexible build, check and fetch dependencies, add platform and OS specific flags
- `Makefile` - wrapper around CMakeLists.txt to easily configure, build, run and clean project

Features:
- Awesome `Makefile` with ability to configure:
  - Use or not to use raylib (`USE_RAYLIB`) and raygui (`USE_RAYGUI`) of any version (`RAYLIB_VERSION`, `RAYGUI_VERSION`)
  - Different `PLATFORM`s (Windows, Linux, MacOS, BSD, Web)
  - Different `BUILD_TYPE`s (Debug, Release)
  - `PROJECT_NAME`, `BUILD_DIR`, `ASSETS_DIR`, `PROJECT_LANGUAGE` (C or C++)
  - `CMAKE_C_COMPILE_LAUNCHER`, `CMAKE_CXX_COMPILE_LAUNCHER`, `CMAKE_C_STANDARD`, `CMAKE_CXX_STANDARD`, `CMAKE_GENERATOR`
- `make help` with useful information
- `flake.nix` with [direnv](https://github.com/nix-community/nix-direnv)
- CI/CD for automatic test builds for Windows, Linux and Web

This template was inspired and relied a lot on the [official raylib gamejam template](https://github.com/raysan5/raylib-gamejam-template), tho it was almost entierely rethought and rewritten to make much more sense (at least for me), be easier to maintain and easier to scale.

### How to start with this template

1. On GitHub page find a button "Use this template" or install `github-cli` and run something like this:
    ```shell
    gh repo create -c -p https://github.com/infgotoinf/enjoy-raylib --public <YOUR-NEW-REPO-NAME>
    ```
1. Edit project information in the `Makefile`.
1. Edit raylib settings by uncommenting lines in the huge code comment in `CMakeLists.txt`.
1. Then install [build dependencies](#build-dependencies).
1. And finally [build the project](#build-instructions).

Enjoy 😎 🤙

> [!IMPORTANT]
> After you are done making your game don't forget to change `LICENSE` (this template is public domain, there's just GPL3 license by default) and this `README.md`, then delete this notice.

---
<!-- Then README.md is done delete everything above till here, including this comment -->

<!-- Replace my username (infgotoinf) and repo name (enjoy-raylib) with yours to get working badges -->
![GitHub commit activity](https://img.shields.io/github/commit-activity/t/infgotoinf/enjoy-raylib)
![GitHub repo size](https://img.shields.io/github/repo-size/infgotoinf/enjoy-raylib?style=flat)
<!-- [![GitHub commits](https://img.shields.io/github/commits-since/infgotoinf/enjoy-raylib/latest)](https://github.com/infgotoinf/enjoy-raylib/commits/master) -->
<!-- ![GitHub Repo stars](https://img.shields.io/github/stars/infgotoinf/enjoy-raylib?style=flat) -->
<!-- ![GitHub contributors](https://img.shields.io/github/contributors/infgotoinf/enjoy-raylib?style=flat) -->

[![Build Project - Linux](https://github.com/infgotoinf/enjoy-raylib/actions/workflows/build_linux.yml/badge.svg)](https://github.com/infgotoinf/enjoy-raylib/actions/workflows/build_linux.yml)
[![Build Project - Windows](https://github.com/infgotoinf/enjoy-raylib/actions/workflows/build_windows.yml/badge.svg)](https://github.com/infgotoinf/enjoy-raylib/actions/workflows/build_windows.yml)
[![Build Project - WebAssembly](https://github.com/infgotoinf/enjoy-raylib/actions/workflows/build_webassembly.yml/badge.svg)](https://github.com/infgotoinf/enjoy-raylib/actions/workflows/build_webassembly.yml)

![logo](./assets/logo.png)

<!-- Put real links here -->
[![itch.io](https://img.shields.io/badge/itch.io-$(Game_Title)-red?logo=itchdotio)](https://game-page)
[![Steam](https://img.shields.io/badge/Steam-$(Game_Title)-blue?logo=steam&logoColor=white)](https://game-page)

<!-- https://shields.io/docs - more bages-->


<!-- Creative hack to display video thumbnail on Github page -->
[![YouTube Trailer](https://img.youtube.com/vi/VIDEO_ID/0.jpg)](https://www.youtube.com/watch?v=VIDEO_ID)
[![YouTube Gameplay](https://img.youtube.com/vi/VIDEO_ID/0.jpg)](https://www.youtube.com/watch?v=VIDEO_ID)


$(Game description)

![main_menu](./screenshots/main_menu.png)

$(Game screenshots)

## Build dependencies

> [!NOTE]
> You need emscripten only if you build for the Web.

### Windows

You must install [MSYS2](https://www.msys2.org/) and launch **UCRT64** console in order to install dependencies and build the project:
```
pacman -S mingw-w64-ucrt-x86_64-gcc \
    mingw-w64-ucrt-x86_64-cmake mingw-w64-ucrt-x86_64-ninja make ccache \
    mingw-w64-ucrt-x86_64-emscripten
```

### Generic GNU/Linux

Follow [official raylib guide](https://github.com/raysan5/raylib/wiki/Working-on-GNU-Linux)

### NixOS

Install [direnv](https://github.com/nix-community/nix-direnv) and run inside project folder:

```
direnv allow
```

### MacOS

Follow [official raylib guide](https://github.com/raysan5/raylib/wiki/Working-on-macOS)

## Build instructions

`make build` - build the game
`make run` - run the game
`make help` - view help options

## Made with

### Libraries and other assets

- [Raylib](https://www.raylib.com/index.html): Zlib
- [Raygui](https://github.com/raysan5/raygui): Zlib
- [$(Dependency)](https://link): $(License)
- [$(Dependency)](https://link): $(License)

### Programs

- [Krita](https://krita.org/)
- [$(Program)](https://link)
- [$(Program)](https://link)

## Controls

| Key | Action |
| --- | ------ |
| $(Key) | $(Action) |
| $(Key) | $(Action) |
| $(Key) | $(Action) |

## Developers

- [$(Developer)](https://link) - $(Role/Tasks developed)
- [$(Developer)](https://link) - $(Role/Tasks developed)
- [$(Developer)](https://link) - $(Role/Tasks developed)
