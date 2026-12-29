cask "tetherlinkutility" do
  version "1.1.12"
  sha256 "4e063fa137049933854b6c8b7e28d154d23b83260e7f999b3b6088d518d2f4af"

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

  # Removes the tunnel background service; it runs as the user, before the app is deleted.
  uninstall_preflight_steps do
    run "Tether Link Utility.app/Contents/MacOS/tetherlinkutility",
        args: ["service-uninstall"], base: :appdir, must_succeed: false
  end

  uninstall launchctl: "com.alparslan.tetherlinkutility.desktop.tunnel"

  zap trash: [
    "/Library/Application Support/TetherLinkUtility",
    "/var/log/tetherlinkutility-tunnel.log",
    "/var/run/tetherlinkutility",
    "~/Library/Application Support/TetherLinkUtility",
    "~/Library/Caches/com.alparslan.tetherlinkutility.desktop",
    "~/Library/Preferences/com.alparslan.tetherlinkutility.desktop.plist",
  ]
end
