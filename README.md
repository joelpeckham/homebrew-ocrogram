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

That taps this repo and trusts the formula (Homebrew 6 requires that for third-party taps). Homebrew installs a prebuilt binary for Apple silicon or Intel. `ocrogram start` installs the login item; `ocrogram stop` removes it.

Requirements, install walkthrough, and troubleshooting: [ocrogram.com](https://ocrogram.com/#install).

To compile the latest [ocrogram](https://github.com/joelpeckham/ocrogram) `main` instead of the last release (needs Go and a Swift 6 toolchain):

```bash
brew install --HEAD joelpeckham/ocrogram/ocrogram
```
