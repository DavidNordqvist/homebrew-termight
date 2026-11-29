cask "termight" do
  version "0.4.0"
  sha256 "c84a90c3f6a2bcc82bbee05441baa3a253dcf9d45a464044756208555815fdc5"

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
