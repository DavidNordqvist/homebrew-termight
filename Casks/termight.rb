cask "termight" do
  version "0.2.0"
  sha256 "32927ba15c66017dab0a94c456ba84f2417feded79b0e43aadffd8ee05d508f2"

  url "https://github.com/DavidNordqvist/Termight/releases/download/v#{version}/Termight-#{version}.dmg"
  name "Termight"
  desc "Run shell commands from a hotkey bar without opening Terminal"
  homepage "https://github.com/DavidNordqvist/Termight"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Termight updates itself (Settings → General → Updates).
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Termight.app"

  uninstall quit: "ca.nordqvist.termight"

  zap trash: [
    "~/Library/Application Support/Termight",
    "~/Library/Caches/termight",
    "~/Library/Logs/termight",
    "~/Library/Preferences/ca.nordqvist.termight.plist",
  ]
end
