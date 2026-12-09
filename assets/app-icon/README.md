# App icon

The mark is the 朝晖影像 logo the project owner supplied (ink-blue and teal mountains, a white frame, warm light at the lower right). It is not the sunrise drawing that was rejected, and it is not the upstream application's artwork.

The wordmark 「朝晖影像」 under the artwork is not part of the icon. The JPEG's white margin outside the rounded square is transparent. There is no sun disc and no rays.

Raster files (PNG, ICO, ICNS) are cropped and scaled from that JPEG. `gdd-ai-image.svg` is only a simplified drawing of the same composition for the scalable icon theme; regenerating the rasters from the SVG would not match the supplied artwork. The nightly files are the same mark, darkened.

## Files

- `gdd-ai-image.ico`: Windows icon, 16–256 px, embedded by `apps/photocraft/build.rs`.
- `gdd-ai-image.icns`: macOS bundle icon.
- `gdd-ai-image-1024.png`: macOS window icon.
- `hicolor/<size>/apps/com.gdd.aiimage.png`: Linux icon theme, named to match the desktop id.
- `gdd-ai-image-nightly.*`: the same mark, darkened.

License: `LICENSE.txt`.
