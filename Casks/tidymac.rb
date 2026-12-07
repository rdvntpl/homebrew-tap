cask "tidymac" do
  version "1.0.0"
  sha256 "61bc6cee5950d02c7f2126bd7c6968860d3add5b011449269e46f3f5498e4cbe"

  url "https://github.com/rdvntpl/homebrew-tap/releases/download/tidymac-#{version}/TidyMac-#{version}.dmg"
  name "TidyMac"
  desc "Disk cleaner, uninstaller and maintenance tool"
  homepage "https://github.com/rdvntpl/homebrew-tap"

  livecheck do
    url :url
    regex(/^tidymac[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :sonoma

  app "TidyMac.app"

  zap trash: [
    "~/Library/Caches/com.hrzn.tidymac",
    "~/Library/Logs/TidyMac",
    "~/Library/Preferences/com.hrzn.tidymac.plist",
    "~/Library/Saved Application State/com.hrzn.tidymac.savedState",
  ]
end
