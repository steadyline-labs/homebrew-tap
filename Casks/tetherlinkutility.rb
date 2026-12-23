cask "tetherlinkutility" do
  version "1.1.4"
  sha256 "c4c66c5cc5de7258e6a21164bac3eae63e2f052032f846154c138832e6b9f2b9"

  url "https://github.com/steadyline-labs/tetherlinkutility-site/releases/download/desktop-v#{version}/TetherLinkUtility-#{version}-macos-universal.dmg",
      verified: "github.com/steadyline-labs/tetherlinkutility-site/"
  name "Tether Link Utility"
  desc "Share your phone's internet with your computer and stop hitting hotspot limits"
  homepage "https://tetherlinkutility.com/download/"

  livecheck do
    url "https://github.com/steadyline-labs/tetherlinkutility-site/releases"
    regex(/desktop-v(\d+(?:\.\d+)+)/i)
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Tether Link Utility.app"

  zap trash: [
    "~/Library/Application Support/Tether Link Utility",
    "~/Library/Caches/com.alparslan.tetherlinkutility.desktop",
    "~/Library/Preferences/com.alparslan.tetherlinkutility.desktop.plist",
  ]
end
