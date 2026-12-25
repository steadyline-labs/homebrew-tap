cask "tetherlinkutility" do
  version "1.1.5"
  sha256 "a34c5d1ea44c1e784145c029195eeceffa9040ea863b2cb0b9ccf96a22cef266"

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
