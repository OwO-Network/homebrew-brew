cask "mist" do
  version "1.1.1"
  sha256 "83d5dbe19ffc0d10079115f7b3ff0e4e6f8f4b243facd184093c644b0b8d8571" # auto-updated by the release workflow

  url "https://github.com/missuo/mist/releases/download/v#{version}/Mist-#{version}.zip"
  name "Mist"
  desc "Native menu bar uploader for S3-compatible storage and S.EE"
  homepage "https://mist.ws/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Mist.app"
  binary "#{appdir}/Mist.app/Contents/MacOS/Mist", target: "mist"

  # Remove the legacy Automator service replaced by the Finder extension.
  postflight_steps do
    remove "~/Library/Services/Upload to Mist.workflow", recursive: true
  end

  uninstall quit: "nz.owo.Mist"

  zap trash: [
    "/tmp/mist-service.log",
    "~/Library/Group Containers/group.nz.owo.Mist",
    "~/Library/Preferences/nz.owo.Mist.plist",
  ]
end
