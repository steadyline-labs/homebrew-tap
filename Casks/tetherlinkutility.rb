cask "tetherlinkutility" do
  version "1.1.7"
  sha256 "46a176f0317cdac33ef631d903925439d67f947ba975dbe84b3d90f71381ee2a"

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
