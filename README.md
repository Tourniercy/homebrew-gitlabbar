# homebrew-gitlabradar

Homebrew tap for [GitLabRadar](https://github.com/Tourniercy/GitLabRadar) — a macOS
menu bar app for GitLab merge requests, pipelines, and releases.

## Install

```bash
brew tap tourniercy/gitlabradar
brew trust tourniercy/gitlabradar   # one-time: this tap runs a small post-install script
brew install --cask gitlabradar
```

The `brew trust` step is required once because the cask clears the macOS
quarantine flag after install (a small `postflight` script), which Homebrew
treats as "untrusted" until you approve it. After that, installs and upgrades
run without any prompt.

## Update

```bash
brew upgrade --cask gitlabradar
```

## Uninstall

```bash
brew uninstall --cask gitlabradar
```

## Notes

- **Apple Silicon (arm64) only.**
- GitLabRadar is distributed with an ad-hoc code signature (no paid Apple
  Developer ID). The cask clears the macOS quarantine flag on install, so the
  app opens normally without the right-click → Open dance.

The cask version here is bumped automatically by the GitLabRadar release workflow
whenever a new `v*` tag is published.

## Acknowledgements

GitLabRadar is inspired by the original
[GitLabRadar](https://github.com/yoanbernabeu/GitLabRadar) by
[Yoan Bernabeu](https://github.com/yoanbernabeu).
