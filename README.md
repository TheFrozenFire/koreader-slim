# koreader-slim

A KOReader fork for the Kobo Libra 2 (N418). Not upstream-compatible.
The UI is English. Other devices, translations, and plugins that are not
part of reading on this device are out.

Upstream KOReader remains the source of the engines (crengine, MuPDF, DjVu).
This tree keeps those engines and cuts the surface around them.

## What ships

Reading, the file manager, highlights, bookmarks, styles, hyphenation,
StarDict lookup, and the Libra 2 frontlight, warmth, and page buttons.

Plugins that stay:

- gestures, hotkeys, externalkeyboard
- coverbrowser, coverimage
- statistics, profiles, docsettingtweak
- autosuspend, autodim, autowarmth, timesync
- calibre, opds

The Kobo package also omits `fonts/noto/NotoSansCJKsc-Regular.otf`.
Sideload a font if a book needs CJK.

## Emulator

Screen preset `kobo-libra2` is 1264×1680 at 300 dpi, the Libra 2 panel.
The framebuffer stays that size when the window manager tiles the window;
SDL letterboxes it.

```
./kodev build
./kodev run -s=kobo-libra2
```

Build prerequisites are in [doc/Building.md](doc/Building.md).

## Kobo package

The Libra 2 is a Mk7 device and uses the `kobo` target
(`arm-kobo-linux-gnueabihf`, glibc 2.15). The toolchain is the
[koxtoolchain](https://github.com/koreader/koxtoolchain) `kobo` tarball,
unpacked so `arm-kobo-linux-gnueabihf-gcc` is on `PATH`. On this machine
that is `~/.local/opt/koxtoolchain/x-tools/arm-kobo-linux-gnueabihf/bin`.

```
export PATH="$HOME/.local/opt/koxtoolchain/x-tools/arm-kobo-linux-gnueabihf/bin:$PATH"
./kodev release -i kobo
```

The zip is the same shape as an upstream Kobo package. Install it the
[usual Kobo way](https://github.com/koreader/koreader/wiki/Installation-on-Kobo-devices).

`base` is the [koreader-base fork](https://github.com/TheFrozenFire/koreader-base)
(`slim` branch).

## License

[AGPL](COPYING), same as KOReader.
