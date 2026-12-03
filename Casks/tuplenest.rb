cask "tuplenest" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.3"
  sha256 arm:   "4170c2d0210ed8b0409739046f739cea51cd817b0f5511936193b05b63434624",
         intel: "62e7588dd2f930c546f214684901936f79864d5c5f7b1347b0eadc0cd3d7c5e4"

  url "https://github.com/talaatmagdyx/TupleNest/releases/download/v#{version}/TupleNest_#{version}_#{arch}.dmg"
  name "TupleNest"
  desc "Desktop SQL client for PostgreSQL and SQLite"
  homepage "https://github.com/talaatmagdyx/TupleNest"

  livecheck do
    url :url
    strategy :github_latest
  end

  # ponytail: the app updates itself (signed updater), so brew upgrade skips it unless --greedy.
  auto_updates true
  depends_on :macos

  app "TupleNest.app"

  zap trash: [
    "~/Library/Application Support/app.tuplenest.desktop",
    "~/Library/Caches/app.tuplenest.desktop",
    "~/Library/Preferences/app.tuplenest.desktop.plist",
    "~/Library/Saved Application State/app.tuplenest.desktop.savedState",
    "~/Library/WebKit/app.tuplenest.desktop",
  ]
end
