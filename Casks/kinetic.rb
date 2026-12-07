cask "kinetic" do
  version "1.6.0"
  sha256 "0afb63a60c99fff21254a80c37e732376055c7e14bc0b07e8ff4f5a765ccdf55"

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
