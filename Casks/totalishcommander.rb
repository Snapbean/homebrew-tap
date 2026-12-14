# Template for Casks/totalishcommander.rb in Snapbean/homebrew-tap; .github/workflows/release.yml
# fills in 0.1.0 and 0639ba59cbbd195b40783b280f0551e3b5ba4b07551aef6b44916ebeef0f645f and pushes it there.
cask "totalishcommander" do
  version "0.1.0"
  sha256 "0639ba59cbbd195b40783b280f0551e3b5ba4b07551aef6b44916ebeef0f645f"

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
