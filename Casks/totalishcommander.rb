# Template for Casks/totalishcommander.rb in Snapbean/homebrew-tap; .github/workflows/release.yml
# fills in 0.1.2 and 225cba78f114f083548fd84bb5124f6d0c866329587db0a156d994a1931f1e97 and pushes it there.
cask "totalishcommander" do
  version "0.1.2"
  sha256 "225cba78f114f083548fd84bb5124f6d0c866329587db0a156d994a1931f1e97"

  url "https://github.com/Snapbean/TotalishCommander/releases/download/v#{version}/TotalishCommander-#{version}.zip"
  name "TotalishCommander"
  desc "Keyboard-first, two-panel file manager"
  homepage "https://github.com/Snapbean/TotalishCommander"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "TotalishCommander.app"

  zap trash: [
    "~/Library/Application Support/TotalishCommander",
    "~/Library/Preferences/dev.totalish.commander.plist",
    "~/Library/Saved Application State/dev.totalish.commander.savedState",
  ]
end
