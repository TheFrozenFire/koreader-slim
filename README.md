# koreader-slim

A KOReader fork for the Kobo Libra 2 (N418). Not upstream-compatible.
The UI is English. Other devices, translations, and plugins that are not
part of reading on this device are out.

Upstream KOReader remains the source of the engines (crengine, MuPDF).
This tree keeps those engines and cuts the surface around them.

## What ships

Reading, the file manager, and the Libra 2 frontlight, warmth, and page buttons.
OPDS is how books get onto the device. The book icon returns to the last book.

Plugins that stay:

- gestures
- statistics, docsettingtweak
- autosuspend
- opds

The Kobo package omits the CJK, Arabic, Bengali, and Devanagari Noto fonts,
and ships only the English hyphenation patterns. Sideload a font if a book
needs another script.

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
