cask "audiocontrol" do
  version "1.4.0"
  sha256 "c1ff973a5cdacc9915c9c79e15f5840d8d7d73f081c305faaf3db2aa078b46f8"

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
