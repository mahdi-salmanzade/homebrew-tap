cask "donutdock" do
  version "1.2.2"
  sha256 "e650ead6fce78574a2b76eae46f27722c3235862d43821d15d7404dd504445ee"

  url "https://github.com/mahdi-salmanzade/DonutDock/releases/download/v#{version}/DonutDock-#{version}.zip"
  name "DonutDock"
  desc "Donut-shaped app launcher that hides the Dock"
  homepage "https://github.com/mahdi-salmanzade/DonutDock"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "DonutDock.app"

  # The Dock only comes back when DonutDock quits. If macOS doesn't let Homebrew ask it to, the signal does.
  uninstall quit:   "app.donutdock.DonutDock",
            signal: [["TERM", "app.donutdock.DonutDock"]]

  zap trash: [
    "~/Library/Caches/app.donutdock.DonutDock",
    "~/Library/HTTPStorages/app.donutdock.DonutDock",
    "~/Library/Preferences/app.donutdock.DonutDock.plist",
  ]
end
