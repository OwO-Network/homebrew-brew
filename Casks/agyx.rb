cask "agyx" do
  version "0.1.0"
  sha256 "1efb943d46ac5892a6de676fdbe0957c20da9faceb16ec87f3664163d580b302"

  url "https://github.com/missuo/agyx/releases/download/v#{version}/Agyx-#{version}.zip"
  name "Agyx"
  desc "Switch Google accounts for the Antigravity CLI and watch their quota"
  homepage "https://github.com/missuo/agyx"

  livecheck do
    url "https://github.com/missuo/agyx/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  # Sparkle updates the app in place, so brew should not treat a newer bundle
  # version as drift.
  auto_updates true
  depends_on macos: :sequoia

  app "Agyx.app"
  binary "#{appdir}/Agyx.app/Contents/MacOS/agyx"

  zap trash: [
    "~/.config/agyx",
    "~/Library/Caches/sb.moe.agyx",
    "~/Library/HTTPStorages/sb.moe.agyx",
    "~/Library/Preferences/sb.moe.agyx.plist",
  ]
end
