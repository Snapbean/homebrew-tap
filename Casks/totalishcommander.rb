# Template for Casks/totalishcommander.rb in Snapbean/homebrew-tap; .github/workflows/release.yml
# fills in 0.1.1 and cca0d822ef72d5c40d0eb26b040c77d981edf0885da89921905819b0db303d35 and pushes it there.
cask "totalishcommander" do
  version "0.1.1"
  sha256 "cca0d822ef72d5c40d0eb26b040c77d981edf0885da89921905819b0db303d35"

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
