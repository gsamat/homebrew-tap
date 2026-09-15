cask "amanu" do
  version "0.4.24"
  sha256 "de826bb0bfddad11ff6e6162728addf71c509d3c5953d3f0639978cffb8bea0c"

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
