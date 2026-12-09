# Modifications

This project is based on PhotoCraft by the ArtCraft / storytold team.

Upstream: <https://github.com/storytold/photocraft>

PhotoCraft is dual-licensed under the MIT License or the Apache License, Version 2.0. Those licenses, `NOTICE`, and the in-code copyright lines are unchanged. The PhotoCraft and ArtCraft names and logos are trademarks of their owners and are not used as this fork's product identity.

## Main changes

- User-facing name is **朝晖影像**. The window title, About window, menus, startup failure dialog, installer, Start menu shortcut, and file-type descriptions use that name.
- The Home screen, Help menu, and About window do not offer links that open a website, repository, issue tracker, or release page.
- Executable filenames are `gdd-ai-image` and `gdd-ai-image-cli`. Cargo package names stay `photocraft` and `photocraft-cli`.
- Application id is `com.gdd.aiimage` (desktop file, Flatpak id, and the OS window id).
- Windows Installer UpgradeCode is `C513858C-D1C2-48A5-8B67-897CBF362DAD`. The main component GUID is `611E4727-E3EC-43B2-BEB1-6DD18EB053AD`. These are new so an install cannot replace or be replaced by official PhotoCraft.
- The upstream icon and `docs/brand/` were removed. The app icon is the supplied 朝晖影像 mark: ink-blue and teal mountains in a white frame, with warm light at the lower right. The wordmark under the artwork is not part of the icon. There is no sun disc and no rays. Raster sizes are in `assets/app-icon/`.
- Help, About, and the home screen no longer open getartcraft.com or the ArtCraft Discord. They open <https://github.com/huan1992929/gdd-ai-image>.
- Update checks use `huan1992929/gdd-ai-image` releases instead of `storytold/photocraft`, so this build cannot install an official PhotoCraft update.
- GitHub Actions no longer request the original authors' signing certificates or notify their release services. Workflow **Windows installer** builds an unsigned Windows x64 MSI and portable zip, and the same for Windows ARM64.

Interface translations are the upstream `craft-i18n` catalogs at `craft-i18n.rev` (`e56d26244bbac099bfd42e23fb12f78a4be418a7`), copied into `third_party/craft-i18n/` so a normal build embeds them without `CRAFT_I18N_DIR`. Only `locales/<code>/photocraft.tsv` and `common.tsv` for the languages this app registers are included, plus `LICENSE-MIT`, `LICENSE-APACHE` and `ATTRIBUTION.md`. The catalogs are MIT OR Apache-2.0, copyright 2026 ArtCraft Team and the craft-i18n contributors. English remains the lookup key. This fork adds Simplified Chinese rows for strings whose English key now says 朝晖影像. A new install starts in Simplified Chinese. Preferences › Interface › Language switches between the embedded languages, including 简体中文 and English, without a restart, and the choice is saved.
