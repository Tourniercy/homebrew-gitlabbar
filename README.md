# homebrew-gitlabbar

Homebrew tap for [GitLabBar](https://github.com/Tourniercy/GitLabBar) — a macOS
menu bar app for GitLab merge requests, pipelines, and releases.

## Install

```bash
brew tap tourniercy/gitlabbar
brew trust tourniercy/gitlabbar   # one-time: this tap runs a small post-install script
brew install --cask gitlabbar
```

The `brew trust` step is required once because the cask clears the macOS
quarantine flag after install (a small `postflight` script), which Homebrew
treats as "untrusted" until you approve it. After that, installs and upgrades
run without any prompt.

## Update

```bash
brew upgrade --cask gitlabbar
```

## Uninstall

```bash
brew uninstall --cask gitlabbar
```

## Notes

- **Apple Silicon (arm64) only.**
- GitLabBar is distributed with an ad-hoc code signature (no paid Apple
  Developer ID). The cask clears the macOS quarantine flag on install, so the
  app opens normally without the right-click → Open dance.

The cask version here is bumped automatically by the GitLabBar release workflow
whenever a new `v*` tag is published.

## Acknowledgements

GitLabBar is inspired by the original
[GitLabBar](https://github.com/yoanbernabeu/GitLabBar) by
[Yoan Bernabeu](https://github.com/yoanbernabeu).
