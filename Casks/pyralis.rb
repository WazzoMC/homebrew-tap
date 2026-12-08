# Homebrew cask for Pyralis. This is the master copy: the release build (.github/workflows/release.yml)
# copies it into github.com/WazzoMC/homebrew-tap (Casks/pyralis.rb) with the new version and sha256
# filled in, so edit it here, never in the tap.
#   Install:  brew install --cask wazzomc/tap/pyralis
cask "pyralis" do
  version "1.3.0"
  sha256 "e57bef6702cef041e3d077a7b975d7dd06e45cd428a2a1b16129e72e127bbfb1"

  url "https://github.com/WazzoMC/pyralis/releases/download/v#{version}/Pyralis-#{version}.dmg"
  name "Pyralis"
  desc "Theme and wallpaper switcher that also themes terminals, editors and tools"
  homepage "https://github.com/WazzoMC/pyralis"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Pyralis updates itself (Check for Updates…), so `brew upgrade` leaves it alone.
  auto_updates true
  depends_on macos: :sonoma

  app "Pyralis.app"

  uninstall quit: "io.github.wazzomc.pyralis"

  # `brew uninstall --zap` also removes Pyralis's settings, preview cache and the update checker's files.
  # Never your wallpapers (~/Pictures/pyralis-wallpapers) or the apps' backups (*.pyralis-backup).
  zap trash: [
    "~/.config/pyralis",
    "~/Library/Caches/io.github.wazzomc.pyralis",
    "~/Library/Caches/Pyralis",
    "~/Library/HTTPStorages/io.github.wazzomc.pyralis",
    "~/Library/Preferences/io.github.wazzomc.pyralis.plist",
  ]

  caveats <<~EOS
    Pyralis is free and open source, but not notarized by Apple yet, so macOS stops it the first time:
      1. Open Pyralis from Applications and click Done.
      2. System Settings › Privacy & Security › scroll down › Open Anyway.
    You only do this once per version.
  EOS
end
