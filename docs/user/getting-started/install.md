---
title: Install gdd AI image
description: Download gdd AI image for Windows 10 or 11, macOS or Linux from this project's GitHub releases.
order: 10
verified: 0.8.2
---

Download a build from the [latest release](https://github.com/huan1992929/gdd-ai-image/releases/latest) on GitHub. In the file names below, `<version>` stands for the version number, for example `0.8.2`. Builds produced by this fork's GitHub Actions are not code-signed.

## Windows

gdd AI image needs Windows 10 or later. On Windows 7 and 8 the installer stops with "gdd AI image needs Windows 10 or later."

1. Open the [latest release](https://github.com/huan1992929/gdd-ai-image/releases/latest).
2. Download `gdd-ai-image-<version>-windows-x64.msi`. It fits most PCs (64-bit Intel and AMD).
3. Run the file and follow the installer.

To run without installing, download `gdd-ai-image-<version>-windows-x64-portable.zip` instead and unzip it.

| Your PC                            | Installer                                | Portable                                          |
|------------------------------------|------------------------------------------|---------------------------------------------------|
| 64-bit Intel or AMD                | `gdd-ai-image-<version>-windows-x64.msi`   | `gdd-ai-image-<version>-windows-x64-portable.zip`   |
| Arm (Snapdragon and other Arm PCs) | `gdd-ai-image-<version>-windows-arm64.msi` | `gdd-ai-image-<version>-windows-arm64-portable.zip` |
| 32-bit                             | `gdd-ai-image-<version>-windows-x86.msi`   | `gdd-ai-image-<version>-windows-x86-portable.zip`   |

This fork's Windows installers from GitHub Actions are not code-signed.

## macOS

1. Download `gdd-ai-image-<version>-macos-universal.dmg`. It is meant for Apple silicon and Intel Macs. This fork does not notarize macOS builds.
2. Open it and drag gdd AI image to Applications.

## Linux

Pick one file from the release. Use `x86_64` for Intel and AMD, or `aarch64` for Arm.

| Format              | File                                         | Notes                                                                              |
|---------------------|----------------------------------------------|------------------------------------------------------------------------------------|
| AppImage            | `gdd-ai-image-<version>-linux-x86_64.AppImage` | Runs anywhere and needs no install.                                                |
| Debian and Ubuntu   | `gdd-ai-image-<version>-linux-x86_64.deb`      |                                                                                    |
| Fedora and openSUSE | `gdd-ai-image-<version>-linux-x86_64.rpm`      |                                                                                    |
| Flatpak             | `gdd-ai-image-<version>-linux-x86_64.flatpak`  | Run `flatpak install --user <file>`, then `flatpak run com.gdd.aiimage`. |
| Tarball             | `gdd-ai-image-<version>-linux-x86_64.tar.gz`   | Unpack it anywhere.                                                                |

The first time you run the AppImage, it adds its icon and menu entry under `~/.local/share`. Set `PHOTOCRAFT_NO_DESKTOP_INTEGRATION=1` to skip that. For RISC-V, take the `riscv64` file: `gdd-ai-image-<version>-linux-riscv64.tar.gz`, `.deb` or `.rpm`. The RISC-V tarball needs glibc 2.39 or newer.

On a Wayland session, files dropped on the gdd AI image window do not open yet. Use **File › Open…** instead, or copy the image in your file manager and paste it with Ctrl+V. To drag and drop, start gdd AI image under XWayland with `WAYLAND_DISPLAY= gdd-ai-image`. gdd AI image shows the right command for your install in a notice until you dismiss it.

## FreeBSD and the web

FreeBSD 15.1 or later (x86_64) has a prebuilt tarball, `gdd-ai-image-<version>-freebsd-x86_64.tar.gz`, laid out like `/usr/local`. The web version comes as `gdd-ai-image-web-<version>.zip`, a static site you host on any web server. It runs in a modern browser.

## Check your download

`SHA256SUMS.txt` on the release lists a checksum for every file.

## Next step

Open an image: [Open and save files](../guides/open-and-save-files.md).
