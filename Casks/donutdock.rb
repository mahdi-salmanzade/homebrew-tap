cask "donutdock" do
  version "1.3.4"
  sha256 "aeb21590781258c25a90a27422c3d7aaa132f55ec99e102a6ba27ec656158524"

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
