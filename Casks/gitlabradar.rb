cask "gitlabradar" do
  version "0.2.7"
  sha256 "33dd86fcabac7b59a8fe709c72b324a3f76205975d9ecd26e4a70b847d05cbf2"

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
