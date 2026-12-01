cask "tuplenest" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.2"
  sha256 arm:   "5b5ec1548c35815258c25f32388a0bf61ce2afcdf300a3711b019f874b02e42d",
         intel: "b05fae75b24d002bbfc0add42d6a9fe78b8184739f58ade01fd48bbf714a0dc8"

  url "https://github.com/talaatmagdyx/TupleNest/releases/download/v#{version}/TupleNest_#{version}_#{arch}.dmg"
  name "TupleNest"
  desc "Desktop SQL client for PostgreSQL"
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
