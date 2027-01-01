cask "donutdock" do
  version "1.3.2"
  sha256 "2fc4a8c7c7ec6be85c5ab947d622eef9722b00e875963726dbb77427a4ab95fc"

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
