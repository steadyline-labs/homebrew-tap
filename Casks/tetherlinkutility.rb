cask "tetherlinkutility" do
  version "1.1.8"
  sha256 "b3e7290c7133a4ada97e8d146ae2e6168ecee065acb2e797bda6749a4194b2ca"

  url "https://github.com/steadyline-labs/tetherlinkutility-site/releases/download/desktop-v#{version}/TetherLinkUtility-#{version}-macos-universal.dmg"
  name "Tether Link Utility"
  desc "Share your phone's internet with your computer and stop hitting hotspot limits"
  homepage "https://tetherlinkutility.com/download/"

  livecheck do
    url "https://github.com/steadyline-labs/tetherlinkutility-site/releases"
    regex(/desktop-v(\d+(?:\.\d+)+)/i)
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Tether Link Utility.app"

  zap trash: [
    "~/Library/Application Support/TetherLinkUtility",
    "~/Library/Caches/com.alparslan.tetherlinkutility.desktop",
    "~/Library/Preferences/com.alparslan.tetherlinkutility.desktop.plist",
  ]
end
