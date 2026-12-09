# Modifications

This project is based on PhotoCraft by the ArtCraft / storytold team.

Upstream: <https://github.com/storytold/photocraft>

PhotoCraft is dual-licensed under the MIT License or the Apache License, Version 2.0. Those licenses, `NOTICE`, and the in-code copyright lines are unchanged. The PhotoCraft and ArtCraft names and logos are trademarks of their owners and are not used as this fork's product identity.

## GDD edition

The `gdd-brand` branch contains GDD 影像, branded for 浙工大设计院. The app uses the authorized official GDD mark with the label 影像, documented in `assets/app-icon/README.md`. The Windows installer and portable package use `gdd-image.exe` and `gdd-image-cli.exe`, and the installer has an independent upgrade code and Windows shell registrations.

## Main changes

- User-facing name is **GDD 影像**. The window title, About window, menus, startup failure dialog, installer, Start menu shortcut, and file-type descriptions use that name.
- The Home screen, Help menu, and About window do not offer links that open a website, repository, issue tracker, or release page.
- Cargo builds `gdd-ai-image` and `gdd-ai-image-cli`. The Windows package distributes `gdd-image.exe` and `gdd-image-cli.exe`. Cargo package names stay `photocraft` and `photocraft-cli`.
- Application id is `com.gdd.aiimage` (desktop file, Flatpak id, and the OS window id).
- Windows Installer UpgradeCode is `7007E8C0-2DF8-4D77-81DE-07B5973DE5B2`. The main component GUID is `632B2C74-933A-40CF-954A-E413F894BE4A`. These are new so an install cannot replace or be replaced by official PhotoCraft.
- The app icon pairs the official GDD mark with the product label 影像. See `assets/app-icon/README.md` for artwork credits.
- Update checks use `huan1992929/gdd-ai-image` releases instead of `storytold/photocraft`, so this build cannot install an official PhotoCraft update.
- GitHub Actions no longer request the original authors' signing certificates or notify their release services. Workflow **Windows installer** builds an unsigned Windows x64 MSI and portable zip, and the same for Windows ARM64.

Interface translations are the upstream `craft-i18n` catalogs at `craft-i18n.rev` (`e56d26244bbac099bfd42e23fb12f78a4be418a7`), copied into `third_party/craft-i18n/` so a normal build embeds them without `CRAFT_I18N_DIR`. Only `locales/<code>/photocraft.tsv` and `common.tsv` for the languages this app registers are included, plus `LICENSE-MIT`, `LICENSE-APACHE` and `ATTRIBUTION.md`. The catalogs are MIT OR Apache-2.0, copyright 2026 ArtCraft Team and the craft-i18n contributors. English remains the lookup key. This fork adds Simplified Chinese rows for strings whose English key now says GDD 影像. A new install starts in Simplified Chinese. Preferences › Interface › Language switches between the embedded languages, including 简体中文 and English, without a restart, and the choice is saved.
