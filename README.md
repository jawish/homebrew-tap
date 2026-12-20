# Homebrew tap for ProcSpy

[ProcSpy](https://procspy.app) is a process monitor for Apple silicon Macs running macOS 14 or later.

```sh
brew trust jawish/tap        # Homebrew 7 asks you to trust a tap once
brew install --cask jawish/tap/procspy
```

The cask installs the signed, notarized download from procspy.app. ProcSpy is free for 14 days, then a one-time purchase. `brew uninstall --zap procspy` also removes its history and settings.
