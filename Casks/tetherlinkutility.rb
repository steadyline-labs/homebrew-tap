cask "tetherlinkutility" do
  version "1.1.10"
  sha256 "fd2151659d998198a32e79d83ff8b25d993c7d710fc74058c59839795c1828e4"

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
