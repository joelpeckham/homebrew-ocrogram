<p align="center">
  <img src="ocrogram.svg" alt="ocrogram" width="220">
</p>

# homebrew-ocrogram

Take a screenshot. Paste the text.

Homebrew tap for [ocrogram](https://ocrogram.com) — a set-and-forget Mac tool that OCRs screenshots onto the clipboard with Apple Vision. Source: [joelpeckham/ocrogram](https://github.com/joelpeckham/ocrogram).

```bash
brew install joelpeckham/ocrogram/ocrogram
ocrogram start
```

That taps this repo and trusts the formula (Homebrew 6 requires that for third-party taps). `ocrogram start` installs the login item; `ocrogram stop` removes it.

Homebrew compiles from source, so you need Go and a Swift toolchain it accepts. If it says Xcode is outdated, update Xcode (or the Command Line Tools) to the version for your macOS, or remove an older `/Applications/Xcode.app` so Homebrew can use the CLT.

Requirements, install walkthrough, and troubleshooting: [ocrogram.com](https://ocrogram.com/#install).

To build the latest [ocrogram](https://github.com/joelpeckham/ocrogram) `main` instead of the last release:

```bash
brew install --HEAD joelpeckham/ocrogram/ocrogram
```
