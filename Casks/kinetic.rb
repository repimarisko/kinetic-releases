cask "kinetic" do
  version "1.5.0"
  sha256 "cf31d7aef7567fda6245421c4c47651f155af0e12ab288a2f1c5ff3c3d3f7737"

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
