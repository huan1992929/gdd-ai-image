# Modifications

This project is based on PhotoCraft by the ArtCraft / storytold team.

Upstream: <https://github.com/storytold/photocraft>

PhotoCraft is dual-licensed under the MIT License or the Apache License, Version 2.0. Those licenses, `NOTICE`, and the in-code copyright lines are unchanged. The PhotoCraft and ArtCraft names and logos are trademarks of their owners and are not used as this fork's product identity.

## Main changes

- User-facing name is **gdd AI image**. The window title, About window, menus, startup failure dialog, installer, Start menu shortcut, and file-type descriptions use that name.
- Executable filenames are `gdd-ai-image` and `gdd-ai-image-cli`. Cargo package names stay `photocraft` and `photocraft-cli`.
- Application id is `com.gdd.aiimage` (desktop file, Flatpak id, and the OS window id).
- Windows Installer UpgradeCode is `C513858C-D1C2-48A5-8B67-897CBF362DAD`. The main component GUID is `611E4727-E3EC-43B2-BEB1-6DD18EB053AD`. These are new so an install cannot replace or be replaced by official PhotoCraft.
- The upstream icon and `docs/brand/` were removed. The icon is a solid green square with the letter G.
- Help, About, and the home screen no longer open getartcraft.com or the ArtCraft Discord. They open <https://github.com/huan1992929/gdd-ai-image>.
- Update checks use `huan1992929/gdd-ai-image` releases instead of `storytold/photocraft`, so this build cannot install an official PhotoCraft update.
- GitHub Actions no longer request the original authors' signing certificates or notify their release services. Workflow **Windows installer** builds an unsigned Windows x64 MSI and portable zip, and the same for Windows ARM64.

Interface translations live in the upstream `craft-i18n` catalogs, which are not copied into this repository. English is the lookup key. Where a catalog still has a translation for the old product name, the new English key is shown instead, including in Simplified Chinese and Traditional Chinese.
