cask "kinetic" do
  version "1.4.0"
  sha256 "dd824f4a5741f67e21a3b5cc5734aa05eb143846cc1be8b4fce06ba63f53f2d2"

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
