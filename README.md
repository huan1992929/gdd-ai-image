# GDD 影像

浙工大设计院品牌版在 `gdd-brand` 分支维护。

GDD 影像 is a modified version of [PhotoCraft](https://github.com/storytold/photocraft), an open-source native image editor by the ArtCraft / storytold team.

This fork changes the user-facing name, icons, installer identity, and update target. The image-editing engine is the upstream code. Internal Rust crate names stay `photocraft-*` so the build still matches the upstream layout.

## License

PhotoCraft, and this fork, are dual-licensed under either of

- the MIT License ([LICENSE-MIT](LICENSE-MIT))
- the Apache License, Version 2.0 ([LICENSE-APACHE](LICENSE-APACHE))

at your option. Copyright notices are kept. See [NOTICE](NOTICE) and [MODIFICATIONS.md](MODIFICATIONS.md).

The PhotoCraft and ArtCraft names and logos are trademarks of their owners. They are not part of this fork's user interface. This repository does not use the names Photoshop, Acrobat, or Adobe as a product name.

## What you can do

Open and edit layered images, including PSD and PSB documents, with masks, adjustment layers, type, vectors, and brushes. The desktop app, the `gdd-ai-image-cli` command-line tool, and the automation interface share one engine.

## Build

The desktop app and the command-line tool:

```sh
cargo build -p photocraft -p photocraft-cli
```

The package names stay `photocraft` and `photocraft-cli`. The programs they produce are `gdd-ai-image` and `gdd-ai-image-cli`.

The Windows package contains `gdd-image.exe` and `gdd-image-cli.exe`. Windows installers (MSI and portable zip) are built with `packaging/windows/package.ps1`. GitHub Actions workflow **Windows installer** can build the x64 and ARM64 packages. Those builds are unsigned.

## Upstream

Original project: <https://github.com/storytold/photocraft>

Changes made in this fork are listed in [MODIFICATIONS.md](MODIFICATIONS.md).
