cask "audiocontrol" do
  version "1.3.0"
  sha256 "cc58e6a5bc0cab13b1f93f82433243698ba9afcf5e5c9a309601c8f2a967187e"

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
