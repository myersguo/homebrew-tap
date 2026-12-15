# myersguo/homebrew-tap

Homebrew tap for [MDB](https://github.com/myersguo/mdb),
[CDisk](https://github.com/myersguo/cdisk),
[AGM](https://github.com/myersguo/agm),
[LCoder](https://github.com/myersguo/LCoder),
[Local Recorder](https://github.com/myersguo/local-recorder),
[Musica](https://github.com/myersguo/musica), and
[Typo](https://github.com/myersguo/typo).

## Application casks

```bash
brew install --cask myersguo/tap/mdb
brew install --cask myersguo/tap/cdisk
brew install --cask myersguo/tap/agm
brew install --cask myersguo/tap/lcoder
brew install --cask myersguo/tap/local-recorder
brew install --cask myersguo/tap/musica
```

These builds are not notarized yet; if Gatekeeper blocks the first launch,
clear the quarantine attribute for that app only, for example:

```bash
xattr -dr com.apple.quarantine "/Applications/Local Recorder.app"
```

## Typo

Install the Apple Silicon Markdown editor from source with Homebrew 7 and
Xcode Command Line Tools.

```bash
brew install myersguo/tap/typo
typo
```

Run `typo path/to/file.md` to open a document from the terminal.
