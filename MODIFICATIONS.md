# Modifications

This project is based on PhotoCraft by the ArtCraft / storytold team.

Upstream: <https://github.com/storytold/photocraft>

PhotoCraft is dual-licensed under the MIT License or the Apache License, Version 2.0. The license texts and upstream copyright and third-party notices are retained. The PhotoCraft and ArtCraft names and logos are trademarks of their owners and are not used as this fork's product identity.

## 安道影像 edition

The `antao-brand` branch contains 安道影像. The original 朝晖 edition stays on `main`; the existing GDD edition stays on `gdd-brand`.

- Window, About, installer, Start menu and executable metadata use **安道影像**.
- The Windows installer and portable ZIP use `antao-image.exe` and `antao-image-cli.exe`. Cargo package names remain `photocraft` and `photocraft-cli`.
- Independent app ID: `com.antao.image`. Settings and recovery live under `antao-image`; portable data remains next to the executable under `antao-image-data`.
- Independent MSI UpgradeCode: `37199D3D-19B2-4E7E-B03B-4F50676B0D43`. Main component GUID: `C278B2D7-ED8F-4213-A0A3-FC64B997DD42`. The existing `.pcraft` project format is unchanged; the installer registers this edition under Open with without setting it as the default.
- The original vector app icon is documented in `assets/app-icon/README.md`. Upstream code, notices, translation licensing and file format compatibility are unchanged.
- The shared repository has multiple editions; automatic updates are disabled for this edition to avoid switching brands.
- Windows x64 and ARM64 installers and portable ZIP files are available as build artifacts. This branch does not enable nightly signing, release publication or external notifications.

## Main changes

- User-facing name is **安道影像**. The window title, About window, menus, startup failure dialog, installer, Start menu shortcut, and file-type descriptions use that name.
- The Home screen, Help menu, and About window do not offer links that open a website, repository, issue tracker, or release page.
- Cargo builds `antao-image` and `antao-image-cli`. The Windows package distributes `antao-image.exe` and `antao-image-cli.exe`. Cargo package names stay `photocraft` and `photocraft-cli`.
- Application id is `com.antao.image` (desktop file, Flatpak id, and the OS window id).
- Windows Installer UpgradeCode is `37199D3D-19B2-4E7E-B03B-4F50676B0D43`. The main component GUID is `C278B2D7-ED8F-4213-A0A3-FC64B997DD42`. These are new so an install cannot replace or be replaced by official PhotoCraft.
- GitHub Actions no longer request the original authors' signing certificates or notify their release services. Workflow **Windows installer** builds an unsigned Windows x64 MSI and portable zip, and the same for Windows ARM64.

Interface translations are the upstream `craft-i18n` catalogs at `craft-i18n.rev` (`e56d26244bbac099bfd42e23fb12f78a4be418a7`), copied into `third_party/craft-i18n/` so a normal build embeds them without `CRAFT_I18N_DIR`. Only `locales/<code>/photocraft.tsv` and `common.tsv` for the languages this app registers are included, plus `LICENSE-MIT`, `LICENSE-APACHE` and `ATTRIBUTION.md`. The catalogs are MIT OR Apache-2.0, copyright 2026 ArtCraft Team and the craft-i18n contributors. English remains the lookup key. This fork adds Simplified Chinese rows for strings whose English key now says 安道影像. A new install starts in Simplified Chinese. Preferences › Interface › Language switches between the embedded languages, including 简体中文 and English, without a restart, and the choice is saved.
