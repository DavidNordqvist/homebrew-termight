cask "termight" do
  version "0.3.0"
  sha256 "735caac12417bede8ca0bc7ce00f97d2a599d6bc6706c53aaecb66231c8f0418"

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
