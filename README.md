# homebrew-gitlabbar

Homebrew tap for [GitLabBar](https://github.com/Tourniercy/GitLabBar) — a macOS
menu bar app for GitLab merge requests, pipelines, and releases.

## Install

```bash
brew tap tourniercy/gitlabbar
brew install --cask gitlabbar
```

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
