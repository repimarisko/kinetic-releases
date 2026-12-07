cask "kinetic" do
  version "1.5.0"
  sha256 "f12caeb1b316ea82b7e022c61b730f2cdf47dc97ac4e4eb19bd7b726b2f7b6e4"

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
