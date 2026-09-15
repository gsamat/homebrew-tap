cask "amanu" do
  version "0.4.25"
  sha256 "232d93fc74ac577eaaa50c168cbcd3429317cbe61d401b8100b34de55d2c2dd7"

  url "https://github.com/gsamat/amanu/releases/download/v#{version}/amanu-v#{version}-macos-universal.dmg"
  name "Amanu"
  desc "Local-first automatic meeting recorder and transcriber"
  homepage "https://amanu.me/"

  livecheck do
    url "https://amanu.me/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Amanu.app"
  binary "#{appdir}/Amanu.app/Contents/MacOS/Amanu", target: "amanu"

  uninstall quit:       "me.samat.amanu",
            login_item: "Amanu"

  zap trash: [
    "~/.config/amanu",
    "~/.local/bin/amanu",
    "~/Library/Preferences/me.samat.amanu.plist",
    "~/Library/Saved Application State/me.samat.amanu.savedState",
  ]
end
