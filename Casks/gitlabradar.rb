cask "gitlabradar" do
  version "0.2.6"
  sha256 "c1d715772dec80e5d9f29f584aed2172bc960ef4166f16a0a9cf106ab422d1f7"

  url "https://github.com/Tourniercy/GitLabRadar/releases/download/v#{version}/GitLabRadar-darwin-arm64-#{version}.zip",
      verified: "github.com/Tourniercy/GitLabRadar/"
  name "GitLabRadar"
  desc "Menu bar app for GitLab merge requests, pipelines, and releases"
  homepage "https://github.com/Tourniercy/GitLabRadar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "GitLabRadar.app"

  postflight do
    # GitLabRadar ships with an ad-hoc code signature (no paid Apple Developer
    # ID), so macOS quarantines it and Gatekeeper blocks the first launch.
    # Clear the quarantine flag so it opens without the right-click -> Open
    # dance -- both on a fresh install and after each `brew upgrade`.
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/GitLabRadar.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/GitLabRadar",
    "~/Library/Logs/GitLabRadar",
    "~/Library/Preferences/com.tourniercy.gitlabradar.plist",
    "~/Library/Saved Application State/com.tourniercy.gitlabradar.savedState",
  ]
end
