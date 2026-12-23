<div align="center">

<img src="docs/images/icon.png" width="112" alt="Mintype icon">

# Mintype

A native typing trainer for macOS, Windows and Linux.<br>
No account and no browser. Typing works offline.

[![Latest release](https://img.shields.io/github/v/release/GeronimoCastano/mintype?color=8cd5ca&labelColor=1c1f26)](https://github.com/GeronimoCastano/mintype/releases/latest)
[![MIT license](https://img.shields.io/badge/license-MIT-8cd5ca?labelColor=1c1f26)](LICENSE)
![macOS, Windows and Linux](https://img.shields.io/badge/macOS%20%C2%B7%20Windows%20%C2%B7%20Linux-8cd5ca?labelColor=1c1f26)

**[Download](#download)** · [Features](#features) · [Build from source](#build-from-source)

<img src="docs/images/demo.gif" width="860" alt="Typing a test with live speed and accuracy">

<picture>
  <source media="(prefers-color-scheme: light)" srcset="docs/images/home-light.png">
  <img src="docs/images/home.png" width="860" alt="Mintype before a 30 second test">
</picture>

</div>

## Download

| System | File | Needs |
| --- | --- | --- |
| **macOS** | [mintype-macos.dmg](https://github.com/GeronimoCastano/mintype/releases/latest/download/mintype-macos.dmg) | macOS 13 or later, Apple silicon or Intel |
| **Windows** | [mintype-windows-x64-setup.exe](https://github.com/GeronimoCastano/mintype/releases/latest/download/mintype-windows-x64-setup.exe) | Windows 10 or later, 64-bit |
| Windows, no installer | [mintype-windows-x64-portable.zip](https://github.com/GeronimoCastano/mintype/releases/latest/download/mintype-windows-x64-portable.zip) | Unzip and run `mintype.exe` |
| **Debian, Ubuntu** | `.deb` for [x86_64](https://github.com/GeronimoCastano/mintype/releases/latest/download/mintype-linux-x86_64.deb) or [arm64](https://github.com/GeronimoCastano/mintype/releases/latest/download/mintype-linux-aarch64.deb) | Ubuntu 24.04, Debian 13 or later |
| **Other Linux** | AppImage for [x86_64](https://github.com/GeronimoCastano/mintype/releases/latest/download/mintype-linux-x86_64.AppImage) or [arm64](https://github.com/GeronimoCastano/mintype/releases/latest/download/mintype-linux-aarch64.AppImage) | glibc 2.39 or later |

From version 1.1.0, the installed app, the Mac app, the AppImage and the `.tar.gz` update themselves
after you agree. Mintype asks GitHub for a new release once a day, which you can turn off in Settings. The
portable zip and the `.deb` open the download page.

The [release page](https://github.com/GeronimoCastano/mintype/releases/latest) also has `.tar.gz` archives and SHA-256 checksums.

<details>
<summary><b>First start on macOS</b></summary>

Apple has not notarized the app, so macOS blocks it the first time. Drag Mintype to Applications and
open it once. Then go to **System Settings → Privacy & Security** and click **Open Anyway**.

</details>

<details>
<summary><b>First start on Windows</b></summary>

The installer has no code-signing certificate, so SmartScreen shows a warning. Click **More info**,
then **Run anyway**. The installer needs no administrator rights.

</details>

<details>
<summary><b>First start on Linux</b></summary>

Install the `.deb`:

```sh
sudo apt install ./mintype-linux-x86_64.deb
```

Or run the AppImage:

```sh
chmod +x mintype-linux-x86_64.AppImage
./mintype-linux-x86_64.AppImage
```

</details>

## Features

**Tests.** Type against the clock, for a number of words, through a quote, or without a target in zen
mode. Paste your own text or code, or load a word list from a file. Add punctuation and numbers.

**Results.** See your speed, accuracy and consistency, with a graph of each second and the errors you
made. Practice the words you missed.

<div align="center">
<img src="docs/images/results.png" width="820" alt="Results with a speed graph and error marks">
</div>

**History.** Mintype keeps your tests on your computer, with a personal best for each test length.

<div align="center">
<img src="docs/images/history.png" width="820" alt="History with personal bests and a speed trend">
</div>

**Themes.** Pick one of five palettes, dark or light, or follow your system. Choose from six monospaced
fonts and five caret styles.

<div align="center">
<img src="docs/images/palettes.png" width="820" alt="Deep mint, Solarized, Gruvbox, Nord and high contrast in dark and light">
</div>

**Settings.** Change how the caret moves, what the live statistics show and when a test fails. Turn on
key sounds, a pace caret, tape mode or blind mode.

<div align="center">
<img src="docs/images/settings.png" width="820" alt="Settings page">
</div>

**Languages.** Practice in English, Spanish, French, German, Portuguese or Italian. Accents and dead
keys work with your own keyboard layout.

## Shortcuts

| Keys | Action |
| --- | --- |
| <kbd>Tab</kbd> then <kbd>Enter</kbd> | Restart the test |
| <kbd>Esc</kbd> | Open the command menu, or go back |
| <kbd>⌘ ,</kbd> or <kbd>Ctrl ,</kbd> | Open settings |
| <kbd>Alt</kbd>, <kbd>Ctrl</kbd> or <kbd>⌘</kbd> with <kbd>Backspace</kbd> | Delete the current word |

You can move restart to <kbd>Tab</kbd>, <kbd>Enter</kbd> or <kbd>Esc</kbd> alone in **Settings → General**.

## Differences between systems

| | macOS | Windows | Linux |
| --- | --- | --- | --- |
| Follows the system keyboard layout | Yes | Yes | Yes |
| Emulates another installed layout | Yes | No | No |
| Key sounds | System instruments | System synthesizer | Built-in synthesizer |
| Settings and history | App preferences | `%APPDATA%\KestrelUI\mintype` | `~/.local/share/KestrelUI/mintype` |

## Build from source

Mintype is written in [Kestrel](https://github.com/GeronimoCastano/kestrel) and drawn by
[Kestrel UI](https://github.com/GeronimoCastano/kestrel-ui). You need Kestrel 0.9.0 and the main branch
of Kestrel UI. Clone the three repositories side by side, then on a Mac:

```sh
brew install cmake ninja sdl3 freetype harfbuzz libunibreak fribidi sqlite3
cargo build --release --manifest-path kestrel/Cargo.toml
make -C kestrel-ui engine
mintype/tools/build.sh
mintype/build/mintype
```

`tools/package.sh macos`, `windows` or `linux` makes the downloads. The
[release workflow](.github/workflows/release.yml) lists the libraries and tools each one needs. A Mac
builds the Windows version too.

## Credits

- [Monkeytype](https://monkeytype.com) inspired the test flow and scoring. Mintype is a separate
  project with its own code.
- The French, German, Portuguese and Italian word lists come from
  [FrequencyWords](https://github.com/hermitdave/FrequencyWords) by Hermit Dave.
- Roboto Mono, JetBrains Mono, Space Mono, IBM Plex Mono, Fira Code, Anonymous Pro and Lexend Deca
  ship under the SIL Open Font License. See [fonts](fonts/README.md).

## License

The code is under the [MIT license](LICENSE). The four adapted word lists stay under
[CC BY-SA 4.0](WORDLISTS.md).
