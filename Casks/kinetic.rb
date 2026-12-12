cask "kinetic" do
  version "1.7.0"
  sha256 "181123fabb485372cdf1a2dddd24cf4b3303bd7910b7909853a62223c97803e8"

  url "https://github.com/repimarisko/kinetic-releases/releases/download/v#{version}/KINETIC_#{version}_aarch64.dmg",
      verified: "github.com/repimarisko/kinetic-releases/"
  name "KINETIC"
  desc "Minimalist high-tech BitTorrent client with live telemetry & media streaming"
  homepage "https://kinetic-torrent.vercel.app/"

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "KINETIC.app"

  zap trash: [
    "~/Library/Application Support/KINETIC",
    "~/Library/LaunchAgents/com.kinetic.torrent.plist",
    "~/Library/Preferences/com.kinetic.torrent.plist",
  ]
end
