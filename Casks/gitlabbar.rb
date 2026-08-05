cask "gitlabbar" do
  version "0.1.0"
  sha256 "b24ced84358327c2705ec0386eb23eab6cd794afccda606ceada002786513b4e"

  url "https://github.com/Tourniercy/GitLabBar/releases/download/v#{version}/GitLabBar-darwin-arm64-#{version}.zip",
      verified: "github.com/Tourniercy/GitLabBar/"
  name "GitLabBar"
  desc "Menu bar app for GitLab merge requests, pipelines, and releases"
  homepage "https://github.com/Tourniercy/GitLabBar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "GitLabBar.app"

  postflight do
    # GitLabBar ships with an ad-hoc code signature (no paid Apple Developer
    # ID), so macOS quarantines it and Gatekeeper blocks the first launch.
    # Clear the quarantine flag so it opens without the right-click -> Open
    # dance -- both on a fresh install and after each `brew upgrade`.
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/GitLabBar.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/GitLabBar",
    "~/Library/Logs/GitLabBar",
    "~/Library/Preferences/com.tourniercy.gitlabbar.plist",
    "~/Library/Saved Application State/com.tourniercy.gitlabbar.savedState",
  ]
end
