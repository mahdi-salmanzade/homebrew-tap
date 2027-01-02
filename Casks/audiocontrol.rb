cask "audiocontrol" do
  version "1.4.1"
  sha256 "9a6813dbd14f15658822027c8d89b67ffc6cfc80f3cccf915914d1c62c571813"

  url "https://github.com/mahdi-salmanzade/AudioControl/releases/download/v#{version}/AudioControl-#{version}.zip"
  name "AudioControl"
  desc "Volume slider for every app"
  homepage "https://github.com/mahdi-salmanzade/AudioControl"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "AudioControl.app"

  uninstall quit: "app.audiocontrol.AudioControl"

  zap trash: [
    "~/Library/Caches/app.audiocontrol.AudioControl",
    "~/Library/HTTPStorages/app.audiocontrol.AudioControl",
    "~/Library/Preferences/app.audiocontrol.AudioControl.plist",
  ]
end
