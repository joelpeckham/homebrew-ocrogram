# homebrew-ocrogram

Homebrew tap for [ocrogram](https://github.com/joelpeckham/ocrogram).

```bash
brew install --HEAD joelpeckham/ocrogram/ocrogram
ocrogram start
```

The fully qualified name taps this repo and trusts the formula (Homebrew 6 requires that for third-party taps). `--HEAD` builds [ocrogram](https://github.com/joelpeckham/ocrogram) `main`. After a tagged release, drop `--HEAD` and set `url` and `sha256` in `Formula/ocrogram.rb`.

Homebrew compiles from source. If it says Xcode is outdated, update Xcode (or the Command Line Tools) to the version for your macOS, or remove an older `/Applications/Xcode.app` so Homebrew can use the CLT.
