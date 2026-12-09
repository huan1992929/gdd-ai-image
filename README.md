# 安道影像

安道版在 `antao-brand` 分支独立维护，`main` 保留朝晖版，`gdd-brand` 保留 GDD 版。

安道影像 is a modified version of [PhotoCraft](https://github.com/storytold/photocraft), an open-source native image editor by the ArtCraft / storytold team.

This fork changes the user-facing name, icons, and installer identity. Automatic updates are disabled to keep the editions separate. The image-editing engine is the upstream code. Internal Rust crate names stay `photocraft-*` so the build still matches the upstream layout.

## License

PhotoCraft, and this fork, are dual-licensed under either of

- the MIT License ([LICENSE-MIT](LICENSE-MIT))
- the Apache License, Version 2.0 ([LICENSE-APACHE](LICENSE-APACHE))

at your option. Copyright notices are kept. See [NOTICE](NOTICE) and [MODIFICATIONS.md](MODIFICATIONS.md).

The PhotoCraft and ArtCraft names and logos are trademarks of their owners. They are not part of this fork's user interface. This repository does not use the names Photoshop, Acrobat, or Adobe as a product name.

## What you can do

Open and edit layered images, including PSD and PSB documents, with masks, adjustment layers, type, vectors, and brushes. The desktop app, the `antao-image-cli` command-line tool, and the automation interface share one engine.

## Build

The desktop app and the command-line tool:

```sh
cargo build -p photocraft -p photocraft-cli
```

The package names stay `photocraft` and `photocraft-cli`. The programs they produce are `antao-image` and `antao-image-cli`.

The Windows package contains `antao-image.exe` and `antao-image-cli.exe`. Windows installers (MSI and portable zip) are built with `packaging/windows/package.ps1`. GitHub Actions workflow **Windows installer** can build the x64 and ARM64 packages. Those builds are unsigned.

## Upstream

Original project: <https://github.com/storytold/photocraft>

Changes made in this fork are listed in [MODIFICATIONS.md](MODIFICATIONS.md).
